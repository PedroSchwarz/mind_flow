import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/home/domain/enums/part_of_day.dart';

void main() {
  PartOfDay at(int hour, [int minute = 0]) =>
      PartOfDay.of(DateTime(2026, 1, 1, hour, minute));

  test('morning runs from 05:00 to 11:59', () {
    expect(at(5), PartOfDay.morning);
    expect(at(11, 59), PartOfDay.morning);
  });

  test('afternoon runs from 12:00 to 17:59', () {
    expect(at(12), PartOfDay.afternoon);
    expect(at(17, 59), PartOfDay.afternoon);
  });

  test('evening covers the rest of the day', () {
    expect(at(18), PartOfDay.evening);
    expect(at(0), PartOfDay.evening);
    expect(at(4, 59), PartOfDay.evening);
  });
}
