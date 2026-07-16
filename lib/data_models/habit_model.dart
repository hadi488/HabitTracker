class HabitModel {
  final int notificationId; // unique ID for scheduling notifications
  final String id;
  final String name;
  final int categoryindex;
  final int goal;
  final String frequency;
  final int colorIndex;
  final bool reminderOn;
  final DateTime reminderTime;
  final DateTime createdAt;
  bool isCompleted;

  HabitModel({
    required this.notificationId,
    required this.id,
    required this.name,
    required this.categoryindex,
    required this.goal,
    required this.frequency,
    required this.colorIndex,
    required this.reminderOn,
    required this.reminderTime,
    required this.createdAt,
    required this.isCompleted,
  });
}
