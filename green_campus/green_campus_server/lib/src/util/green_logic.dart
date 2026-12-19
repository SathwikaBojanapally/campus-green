import 'dart:math';

class GreenLogic {
  static const List<String> adminEmails = ['sathwikabojanapally@gmail.com'];

  static bool isAdmin(String email) {
    return adminEmails.contains(email.toLowerCase().trim());
  }

  static double haversineKm(double lat1, double lon1, double lat2, double lon2) {
    const r = 6371.0;
    double toRad(double d) => d * pi / 180.0;
    final dLat = toRad(lat2 - lat1);
    final dLon = toRad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(toRad(lat1)) * cos(toRad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * asin(min(1.0, sqrt(a)));
    return r * c;
  }

  static int calcPoints(String actionType, double co2Saved) {
    int points;
    if (actionType == 'waste_scan') {
      points = 5;
    } else {
      points = (co2Saved * 10).round();
      if (points < 5) points = 5;
    }
    return max(0, min(500, points));
  }

  static double clampCo2(double co2) {
    if (co2.isNaN || co2.isInfinite || co2 < 0) return 0.0;
    return min(100.0, (co2 * 1000).round() / 1000.0);
  }

  static String generateCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rnd = Random();
    String out = '';
    for (int i = 0; i < 8; i++) {
      out += chars[rnd.nextInt(chars.length)];
    }
    return '${out.substring(0, 4)}-${out.substring(4)}';
  }
}
