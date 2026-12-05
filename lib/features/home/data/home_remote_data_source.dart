import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';

typedef HomeRemoteGroup = ({
  KhatmaModel khatma,
  KhatmaMember member,
  int cycle,
  List<HomeReading> readings,
});

abstract interface class HomeRemoteDataSource {
  String? get uid;
  Stream<String?> get accountChanges;
  Future<List<HomeRemoteGroup>> fetch(String uid, DateTime now);
  Future<void> syncReading(HomeReading reading);
}
