import 'package:drift/drift.dart';

import '../../../core/errors/failure.dart';
import '../domain/khatma.dart';
import 'khatma_database.dart';
import 'khatma_model.dart';

class KhatmaLocalDataSource {
  const KhatmaLocalDataSource(this._db);

  final KhatmaDatabase _db;

  Future<KhatmaProfile?> findProfile(String uid) => (_db.select(
    _db.khatmaProfiles,
  )..where((row) => row.uid.equals(uid))).getSingleOrNull();

  Future<void> cacheProfile(
    KhatmaProfile profile, {
    bool Function()? isCurrent,
  }) => _db.transaction(() async {
    if (isCurrent != null && !isCurrent()) return;
    await _db.into(_db.khatmaProfiles).insertOnConflictUpdate(profile);
  });

  Future<void> create(
    KhatmaModel khatma,
    KhatmaProfile creator, {
    bool Function()? isCurrent,
  }) => _db.transaction(() async {
    if (isCurrent != null && !isCurrent()) {
      throw const Failure('تغيّر الحساب. حاول مجددًا.');
    }
    await _db.into(_db.khatmasTable).insert(khatma.toDrift());
    await _db
        .into(_db.khatmaSlots)
        .insert(
          KhatmaSlot(
            khatmaId: khatma.id,
            slot: Khatma.creatorSlot,
            uid: creator.uid,
          ),
        );
    await _db
        .into(_db.khatmaMembers)
        .insert(
          KhatmaMember(
            khatmaId: khatma.id,
            uid: creator.uid,
            slot: Khatma.creatorSlot,
            displayName: creator.name,
            role: Khatma.creatorRole,
            standby: false,
          ),
        );
  });

  Stream<KhatmaModel?> watch(String id, String uid) =>
      (_db.select(_db.khatmasTable)
            ..where((row) => row.id.equals(id) & row.adminId.equals(uid)))
          .watchSingleOrNull()
          .map((row) => row == null ? null : KhatmaModel.fromDrift(row));

  Future<List<KhatmaModel>> queued(String uid) async {
    final rows =
        await (_db.select(_db.khatmasTable)..where(
              (row) =>
                  row.adminId.equals(uid) &
                  row.sync.equalsValue(KhatmaSync.pending),
            ))
            .get();
    return rows.map(KhatmaModel.fromDrift).toList();
  }

  Future<KhatmaMember?> creator(KhatmaModel khatma, String uid) =>
      (_db.select(_db.khatmaMembers)..where(
            (row) => row.khatmaId.equals(khatma.id) & row.uid.equals(uid),
          ))
          .getSingleOrNull();

  Future<void> setSync(
    KhatmaModel khatma,
    KhatmaSync sync, {
    required bool Function() isCurrent,
    String? error,
  }) => _db.transaction(() async {
    if (!isCurrent()) return;
    await (_db.update(_db.khatmasTable)..where(
          (row) =>
              row.id.equals(khatma.id) &
              row.adminId.equals(khatma.adminId) &
              row.sync.equalsValue(KhatmaSync.pending),
        ))
        .write(
          KhatmasTableCompanion(sync: Value(sync), syncError: Value(error)),
        );
  });
}
