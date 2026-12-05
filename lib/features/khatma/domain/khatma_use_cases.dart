import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'khatma.dart';
import 'khatma_repository.dart';

class CreateKhatmaUseCase {
  const CreateKhatmaUseCase(this._repository);

  final KhatmaRepository _repository;

  Future<Either<Failure, Khatma>> call(KhatmaDraft draft) async {
    AppLogger.log('🚀 Executing: CreateKhatmaUseCase');
    final name = draft.name.trim();
    if (name.isEmpty) return left(const Failure('أدخل اسم الختمة.'));

    final date = draft.startDate;
    return _repository.create(
      KhatmaDraft(
        name: name,
        type: draft.type,
        gender: draft.gender,
        startDate: DateTime.utc(date.year, date.month, date.day),
      ),
    );
  }
}

class WatchKhatmaUseCase {
  const WatchKhatmaUseCase(this._repository);

  final KhatmaRepository _repository;

  Stream<Either<Failure, Khatma>> call(String id) {
    AppLogger.log('🚀 Executing: WatchKhatmaUseCase');
    return _repository.watch(id);
  }
}
