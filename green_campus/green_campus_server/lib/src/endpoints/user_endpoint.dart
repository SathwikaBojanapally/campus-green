import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../util/green_logic.dart';

class UserEndpoint extends Endpoint {
  Future<UserDoc?> getOrCreateUser(
      Session session, String email, String name, String photoUrl) async {
    final cleanEmail = email.toLowerCase().trim();
    if (cleanEmail.isEmpty) return null;

    var user = await UserDoc.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );

    if (user == null) {
      user = UserDoc(
        email: cleanEmail,
        name: name.isNotEmpty ? name : 'Campus Student',
        photoUrl: photoUrl,
        department: 'other',
        year: '1st Year',
        lifetimePoints: 0,
        lifetimeCo2: 0.0,
        pointsSpent: 0,
        createdAt: DateTime.now(),
        onboarded: false,
      );
      user = await UserDoc.db.insertRow(session, user);
    }
    return user;
  }

  Future<UserDoc?> updateProfile(
      Session session, int userId, String department, String year) async {
    var user = await UserDoc.db.findById(session, userId);
    if (user == null) return null;

    user.department = department;
    user.year = year;
    user.onboarded = true;
    await UserDoc.db.updateRow(session, user);
    return user;
  }

  Future<bool> isAdmin(Session session, String email) async {
    return GreenLogic.isAdmin(email);
  }
}
