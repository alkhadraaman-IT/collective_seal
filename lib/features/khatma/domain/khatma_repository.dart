import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import 'khatma.dart';

abstract interface class KhatmaRepository {
  Future<Either<Failure, Khatma>> create(KhatmaDraft draft);
  Stream<Either<Failure, Khatma>> watch(String id);
}
