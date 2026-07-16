class AnalyticsModel {
  final int completedTasks;
  final int missedTasks;
  final Map<String, int> weeklyTaskDistribution;
  final Map<String, int> monthlyTaskDistribution;

  AnalyticsModel({
    required this.completedTasks,
    required this.missedTasks,
    required this.weeklyTaskDistribution,
    required this.monthlyTaskDistribution,
  });
}
