import 'package:test/test.dart';
import 'package:green_campus_server/src/util/green_logic.dart';

void main() {
  group('GreenLogic Tests', () {
    test('calcPoints waste_scan is always 5', () {
      expect(GreenLogic.calcPoints('waste_scan', 0.11), 5);
      expect(GreenLogic.calcPoints('waste_scan', 0), 5);
    });

    test('calcPoints carpool calculations and min 5', () {
      // 0.5 kg CO2 * 10 = 5 points
      expect(GreenLogic.calcPoints('carpool', 0.5), 5);
      // 0.1 kg CO2 * 10 = 1 point -> min 5 points
      expect(GreenLogic.calcPoints('carpool', 0.1), 5);
      // 10 kg CO2 * 10 = 100 points
      expect(GreenLogic.calcPoints('carpool', 10.0), 100);
      // capped at 500 points max
      expect(GreenLogic.calcPoints('carpool', 100.0), 500);
    });

    test('clampCo2 clamps values correctly', () {
      expect(GreenLogic.clampCo2(50.12345), 50.123);
      expect(GreenLogic.clampCo2(-5), 0.0);
      expect(GreenLogic.clampCo2(150), 100.0);
    });

    test('isAdmin recognizes admin emails case-insensitively', () {
      expect(GreenLogic.isAdmin('sathwikabojanapally@gmail.com'), true);
      expect(GreenLogic.isAdmin('SathwikaBojanapally@Gmail.com'), true);
      expect(GreenLogic.isAdmin('student@example.edu'), false);
    });

    test('generateCode follows format GC-XXXX-XXXX', () {
      final code = GreenLogic.generateCode();
      expect(code, matches(RegExp(r'^[A-Z0-9]{4}-[A-Z0-9]{4}$')));
    });
  });
}
