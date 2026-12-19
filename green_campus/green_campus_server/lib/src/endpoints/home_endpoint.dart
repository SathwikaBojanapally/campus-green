import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class HomeEndpoint extends Endpoint {
  Future<CampusStats> getStats(Session session) async {
    var stats = await CampusStats.db.findFirstRow(session);
    if (stats == null) {
      stats = CampusStats(
        totalCo2: 0.0,
        totalActions: 0,
        carpoolCo2: 0.0,
        wetWastePotentialCo2: 0.0,
      );
      stats = await CampusStats.db.insertRow(session, stats);
    }
    return stats;
  }

  Future<List<UserDoc>> getTopStudents(Session session) async {
    final users = await UserDoc.db.find(session, limit: 100);
    users.sort((a, b) => b.lifetimePoints.compareTo(a.lifetimePoints));
    return users.take(10).toList();
  }
}
