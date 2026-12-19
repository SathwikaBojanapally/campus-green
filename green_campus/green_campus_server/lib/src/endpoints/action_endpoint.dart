import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../util/green_logic.dart';

class ActionEndpoint extends Endpoint {
  Future<ActionDoc?> addAction(
    Session session,
    int userId,
    String userName,
    String actionType,
    double co2Saved,
    int points,
    String proofPhotoUrl,
    String? bin,
    String? detail,
    String photoHash,
  ) async {
    final clampedCo2 = GreenLogic.clampCo2(co2Saved);
    final trustedPoints = GreenLogic.calcPoints(actionType, clampedCo2);

    return await session.db.transaction((transaction) async {
      final existingClaim = await PhotoClaim.db.findFirstRow(
        session,
        where: (t) => t.photoHash.equals(photoHash),
        transaction: transaction,
      );
      if (existingClaim != null) {
        throw Exception('This photo has already been claimed.');
      }

      await PhotoClaim.db.insertRow(
        session,
        PhotoClaim(
          photoHash: photoHash,
          userId: userId.toString(),
          createdAt: DateTime.now(),
        ),
        transaction: transaction,
      );

      var action = ActionDoc(
        userId: userId.toString(),
        userName: userName,
        actionType: actionType,
        co2Saved: clampedCo2,
        points: trustedPoints,
        proofPhotoUrl: proofPhotoUrl,
        status: 'ok',
        createdAt: DateTime.now(),
        bin: bin,
        detail: detail,
        flaggedAt: null,
      );
      action = await ActionDoc.db.insertRow(session, action, transaction: transaction);

      final user = await UserDoc.db.findById(session, userId, transaction: transaction);
      if (user != null) {
        user.lifetimePoints += trustedPoints;
        user.lifetimeCo2 = (user.lifetimeCo2 + clampedCo2);
        await UserDoc.db.updateRow(session, user, transaction: transaction);
      }

      var stats = await CampusStats.db.findFirstRow(session, transaction: transaction);
      if (stats == null) {
        stats = CampusStats(
          totalCo2: 0.0,
          totalActions: 0,
          carpoolCo2: 0.0,
          wetWastePotentialCo2: 0.0,
        );
        stats = await CampusStats.db.insertRow(session, stats, transaction: transaction);
      }

      stats.totalActions += 1;
      stats.totalCo2 += clampedCo2;
      if (actionType == 'carpool') {
        stats.carpoolCo2 += clampedCo2;
      } else if (bin == 'wet') {
        stats.wetWastePotentialCo2 += clampedCo2;
      }
      await CampusStats.db.updateRow(session, stats, transaction: transaction);

      return action;
    });
  }

  Future<bool> flagAction(Session session, String adminEmail, int actionId) async {
    if (!GreenLogic.isAdmin(adminEmail)) {
      throw Exception('Unauthorized: Admin access required');
    }

    return await session.db.transaction((transaction) async {
      final action = await ActionDoc.db.findById(session, actionId, transaction: transaction);
      if (action == null || action.status == 'flagged') return false;

      action.status = 'flagged';
      action.flaggedAt = DateTime.now();
      await ActionDoc.db.updateRow(session, action, transaction: transaction);

      final uid = int.tryParse(action.userId) ?? 0;
      final user = await UserDoc.db.findById(session, uid, transaction: transaction);
      if (user != null) {
        user.lifetimePoints = (user.lifetimePoints - action.points).clamp(0, 999999);
        user.lifetimeCo2 = (user.lifetimeCo2 - action.co2Saved).clamp(0.0, 999999.0);
        await UserDoc.db.updateRow(session, user, transaction: transaction);
      }

      final stats = await CampusStats.db.findFirstRow(session, transaction: transaction);
      if (stats != null) {
        stats.totalActions = (stats.totalActions - 1).clamp(0, 999999);
        stats.totalCo2 = (stats.totalCo2 - action.co2Saved).clamp(0.0, 999999.0);
        if (action.actionType == 'carpool') {
          stats.carpoolCo2 = (stats.carpoolCo2 - action.co2Saved).clamp(0.0, 999999.0);
        } else if (action.bin == 'wet') {
          stats.wetWastePotentialCo2 = (stats.wetWastePotentialCo2 - action.co2Saved).clamp(0.0, 999999.0);
        }
        await CampusStats.db.updateRow(session, stats, transaction: transaction);
      }

      return true;
    });
  }
}
