import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import 'khatma.dart';
import 'khatma_schedule.dart';

abstract interface class KhatmaRepository {
  Future<Either<Failure, Khatma>> create(
    KhatmaDraft draft,
    KhatmaSchedule schedule,
  );
  Stream<Either<Failure, Khatma>> watch(String id);
}
