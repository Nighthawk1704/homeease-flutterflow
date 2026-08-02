import 'package:flutter_test/flutter_test.dart';
import 'package:homeease/custom_code/functions.dart';

void main() {
  group('generateTimeSlots', () {
    test('produces the seven 10 AM–5 PM slots from the brief', () {
      expect(generateTimeSlots(10, 17), [
        '10:00 AM - 11:00 AM',
        '11:00 AM - 12:00 PM',
        '12:00 PM - 1:00 PM',
        '1:00 PM - 2:00 PM',
        '2:00 PM - 3:00 PM',
        '3:00 PM - 4:00 PM',
        '4:00 PM - 5:00 PM',
      ]);
    });

    test('handles the noon and midday AM/PM boundaries', () {
      expect(generateTimeSlots(11, 13), [
        '11:00 AM - 12:00 PM',
        '12:00 PM - 1:00 PM',
      ]);
    });

    test('returns empty when the range is empty or inverted', () {
      expect(generateTimeSlots(10, 10), isEmpty);
      expect(generateTimeSlots(17, 10), isEmpty);
    });
  });
}
