import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../util/green_logic.dart';

class AdminEndpoint extends Endpoint {
  Future<List<ActionDoc>> getRecentSubmissions(Session session, String adminEmail) async {
    if (!GreenLogic.isAdmin(adminEmail)) {
      throw Exception('Unauthorized: Admin access required');
    }
    final actions = await ActionDoc.db.find(session, limit: 50);
    actions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return actions;
  }

  Future<List<RedemptionDoc>> getAllRedemptions(Session session, String adminEmail) async {
    if (!GreenLogic.isAdmin(adminEmail)) {
      throw Exception('Unauthorized: Admin access required');
    }
    final redemptions = await RedemptionDoc.db.find(session, limit: 100);
    redemptions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return redemptions;
  }
}
