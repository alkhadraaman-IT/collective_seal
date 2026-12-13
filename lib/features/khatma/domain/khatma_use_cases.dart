import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'khatma.dart';
import 'khatma_repository.dart';
import 'khatma_schedule.dart';

class CreateKhatmaUseCase {
  const CreateKhatmaUseCase(this._repository);

  final KhatmaRepository _repository;

  Future<Either<Failure, Khatma>> call(KhatmaDraft draft) async {
    AppLogger.log('🚀 Executing: CreateKhatmaUseCase');
    final name = draft.name.trim();
    if (name.isEmpty) return left(const Failure('أدخل اسم الختمة.'));

    final date = draft.startDate;
    if (draft.type == KhatmaType.weekly && date.weekday != DateTime.friday) {
      return left(const Failure('اختر يوم جمعة لبدء الختمة الأسبوعية.'));
    }
    late final KhatmaSchedule schedule;
    try {
      schedule = KhatmaSchedule.forDate(draft.city, date, draft.type);
    } on Exception {
      return left(const Failure('تعذّر حساب وقت المغرب للمدينة المحددة.'));
    }
    return _repository.create(
      KhatmaDraft(
        name: name,
        type: draft.type,
        gender: draft.gender,
        startDate: date,
        city: draft.city,
      ),
      schedule,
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
