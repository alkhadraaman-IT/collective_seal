import 'package:equatable/equatable.dart';

typedef StatsAssignmentKey = ({
  String khatmaId,
  int cycle,
  String? substituteFor,
});
typedef StatsReadingKey = ({String khatmaId, String id});

class StatsAssignment extends Equatable {
  const StatsAssignment(this.key, this.deadline);

  final StatsAssignmentKey key;
  final DateTime deadline;

  @override
  List<Object> get props => [key, deadline];
}

class StatsReading extends Equatable {
  const StatsReading(
    this.key,
    this.assignment,
    this.doneAt, {
    this.pending = false,
  });

  final StatsReadingKey key;
  final StatsAssignmentKey assignment;
  final DateTime doneAt;
  final bool pending;

  @override
  List<Object> get props => [key, assignment, doneAt, pending];
}

enum StatsMedal {
  bronze(1),
  silver(5),
  gold(10),
  platinum(30);

  const StatsMedal(this.threshold);
  final int threshold;
}

typedef StatsMonth = ({int year, int month, int total});

class StatsState extends Equatable {
  const StatsState({
    required this.months,
    this.completed = 0,
    this.read = 0,
    this.active = 0,
    this.onTime = 0,
    this.assigned = 0,
    this.pending = false,
    this.completeHistory = false,
    this.offline = false,
    this.signedIn = true,
    this.refreshError,
  });

  final List<StatsMonth> months;
  final int completed;
  final int read;
  final int active;
  final int onTime;
  final int assigned;
  final bool pending;
  final bool completeHistory;
  final bool offline;
  final bool signedIn;
  final String? refreshError;

  double? get commitment => assigned == 0 ? null : onTime / assigned;
  bool get isEmpty => read == 0 && active == 0 && assigned == 0;
  bool earned(StatsMedal medal) => completed >= medal.threshold;

  @override
  List<Object?> get props => [
    months,
    completed,
    read,
    active,
    onTime,
    assigned,
    pending,
    completeHistory,
    offline,
    signedIn,
    refreshError,
  ];
}
