import 'package:dartz/dartz.dart';
import 'package:drift/drift.dart';

import '../../../core/errors/failure.dart';
import '../../khatma/data/khatma_database.dart'
    show KhatmaDatabase, WirdJournalsCompanion;
import '../domain/wird_use_cases.dart';

class DriftWirdRepository implements WirdRepository {
  const DriftWirdRepository(this.db, this.currentUid);

  final KhatmaDatabase db;
  final String? Function() currentUid;

  static const _accountChanged = Failure('تغيّر الحساب. افتح الورد مجددًا.');
  static const _readError = Failure('تعذّر فتح الملاحظات المحفوظة.');
  static const _writeError = Failure('تعذّر الحفظ على هذا الجهاز.');

  @override
  Stream<Either<Failure, WirdJournal>> watch(WirdKey key) async* {
    if (currentUid() != key.uid) {
      yield left(_accountChanged);
      return;
    }
    try {
      final query = db.select(db.wirdJournals)
        ..where(
          (row) =>
              row.khatmaId.equals(key.khatmaId) &
              row.cycle.equals(key.cycle) &
              row.uid.equals(key.uid),
        );
      await for (final row in query.watchSingleOrNull()) {
        if (currentUid() != key.uid) {
          yield left(_accountChanged);
          return;
        }
        yield right((
          note: row?.note ?? '',
          helpPending: row?.pendingSync ?? false,
        ));
      }
    } on Exception {
      yield left(_readError);
    }
  }

  @override
  Future<Either<Failure, Unit>> saveNote(WirdKey key, String note) =>
      _save(key, note: Value(note));

  @override
  Future<Either<Failure, Unit>> queueHelp(WirdKey key, int juz) =>
      _save(key, helpJuz: Value(juz), pendingSync: const Value(true));

  Future<Either<Failure, Unit>> _save(
    WirdKey key, {
    Value<String> note = const Value.absent(),
    Value<int?> helpJuz = const Value.absent(),
    Value<bool> pendingSync = const Value.absent(),
  }) => db.transaction(() async {
    if (currentUid() != key.uid) return left(_accountChanged);
    try {
      await db
          .into(db.wirdJournals)
          .insertOnConflictUpdate(
            WirdJournalsCompanion.insert(
              khatmaId: key.khatmaId,
              cycle: key.cycle,
              uid: key.uid,
              note: note,
              helpJuz: helpJuz,
              pendingSync: pendingSync,
            ),
          );
      return right(unit);
    } on Exception {
      return left(_writeError);
    }
  });
}
