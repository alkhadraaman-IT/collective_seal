import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final start = DateTime.utc(2026, 12, 4, 12);

  Khatma group(KhatmaType type) => Khatma(
    id: 'group',
    name: 'ختمة الأصدقاء',
    type: type,
    gender: KhatmaGender.female,
    adminId: 'member',
    startDate: start,
    joinCode: 'test',
    sync: KhatmaSync.synced,
  );

  for (final (type, days) in [
    (KhatmaType.daily, 1),
    (KhatmaType.weekly, 7),
    (KhatmaType.monthly, 30),
  ]) {
    test('${type.name} advances at exactly $days days', () {
      final end = start.add(Duration(days: days));
      final early = HomeCycle.at(
        group(type),
        start.subtract(const Duration(hours: 1)),
      );
      final first = HomeCycle.at(
        group(type),
        end.subtract(const Duration(seconds: 1)),
      );
      final second = HomeCycle.at(group(type), end);

      expect(early.number, 0);
      expect(early.end, start);
      expect(first.number, 1);
      expect(first.remaining, const Duration(seconds: 1));
      expect(first.juzFor(0), 1);
      expect(first.juzFor(29), 30);
      expect(second.number, 2);
      expect(second.juzFor(0), 2);
      expect(second.juzFor(29), 1);
      expect(second.remaining, Duration(days: days));
      expect(
        HomeCycle.at(group(type), start.add(Duration(days: days * 30))).number,
        31,
      );
    });
  }
}
