import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../util/green_logic.dart';

class RewardsEndpoint extends Endpoint {
  Future<RedemptionDoc?> redeemPerk(
    Session session,
    int userId,
    String userName,
    String perkId,
    String perkName,
    int cost,
  ) async {
    return await session.db.transaction((transaction) async {
      final user = await UserDoc.db.findById(session, userId, transaction: transaction);
      if (user == null) throw Exception('User not found');

      final spendable = user.lifetimePoints - user.pointsSpent;
      if (spendable < cost || cost <= 0) {
        throw Exception('Not enough points to redeem this perk.');
      }

      user.pointsSpent += cost;
      await UserDoc.db.updateRow(session, user, transaction: transaction);

      String code = '';
      for (int i = 0; i < 5; i++) {
        final candidate = GreenLogic.generateCode();
        final existing = await RedemptionDoc.db.findFirstRow(
          session,
          where: (t) => t.code.equals(candidate),
          transaction: transaction,
        );
        if (existing == null) {
          code = candidate;
          break;
        }
      }
      if (code.isEmpty) throw Exception('Failed to generate unique reward code.');

      var redemption = RedemptionDoc(
        userId: userId.toString(),
        userName: userName,
        perkId: perkId,
        perkName: perkName,
        pointsCost: cost,
        code: code,
        status: 'new',
        hidden: false,
        createdAt: DateTime.now(),
      );
      redemption = await RedemptionDoc.db.insertRow(session, redemption, transaction: transaction);
      return redemption;
    });
  }

  Future<List<RedemptionDoc>> getMyRedemptions(Session session, int userId) async {
    final list = await RedemptionDoc.db.find(
      session,
      where: (t) => t.userId.equals(userId.toString()) & t.hidden.equals(false),
    );
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Future<bool> hideRedemption(Session session, int userId, int redemptionId) async {
    final redemption = await RedemptionDoc.db.findById(session, redemptionId);
    if (redemption == null || redemption.userId != userId.toString()) return false;
    if (redemption.status != 'used') return false;

    redemption.hidden = true;
    await RedemptionDoc.db.updateRow(session, redemption);
    return true;
  }

  Future<bool> adminMarkUsed(Session session, String adminEmail, int redemptionId) async {
    if (!GreenLogic.isAdmin(adminEmail)) {
      throw Exception('Unauthorized: Admin access required');
    }
    final redemption = await RedemptionDoc.db.findById(session, redemptionId);
    if (redemption == null) return false;

    redemption.status = 'used';
    await RedemptionDoc.db.updateRow(session, redemption);
    return true;
  }
}
