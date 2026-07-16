class DashboardModel {
  final DateTime date;
  final int todayProgress;
  final int streak;
  final int points;
  List<String> completedHabits = [];
  bool todayHabitsCompleted = false;
  DashboardModel({
    required this.date,
    required this.todayProgress,
    required this.streak,
    required this.points,
    required this.completedHabits,
    required this.todayHabitsCompleted,
  });
}
