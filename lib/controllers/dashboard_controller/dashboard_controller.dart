import 'dart:async';

import 'package:get/get.dart';
import 'package:habittracker/controllers/profile_controller/Profile_viewModel.dart';
import 'package:habittracker/data_models/dashboard_model.dart';
import 'package:habittracker/data_models/habit_model.dart';
import 'package:habittracker/utilities/date_utils.dart';

import '../../services/dashboard_controller_db.dart';
import '../analytics_viewModel.dart';

class DashboardController extends GetxController {
  final DashboardControllerDb _dashboardControllerDb = DashboardControllerDb();
  final analyticsController = Get.find<AnalyticsViewmodel>();
  final profileController = Get.find<ProfileController>();
  var todayProgress = 0.obs;
  var streak = 0.obs;
  var points = 0.obs;
  var completedHabits = <String>[];
  RxMap<String, bool> completion = <String, bool>{}.obs;
  var todayHabitsCompleted = false;
  RxBool isToggleLocked = false.obs;
  RxString todayDate = "".obs;
  RxString name = "john Doe!".obs;
  var tempStreak = 0.obs;
  var habits = <HabitModel>[].obs;
  var yesterdayPoints = 0;
  var yesterdayStreak = 0;
  void updateDate() {
    final now = DateTime.now();
    todayDate.value = DateUtilsHelper.formatToday(now);
  }

  @override
  void onInit() {
    print("DashboardController initialized in dashboard_controller.dart");
    super.onInit();
    initDashboard();
  }

  Future<void> initDashboard() async {
    updateDate();
    await retrieveUserName();
    await getLastDayPoints();
    await getYesterdayStreak();
    await retrieveUserProgress();
    await getAllTodayHabits();
  }

  void onClose() {
    super.onClose();
  }

  void toggleHabitCompletion(String id) async {
    if (isToggleLocked.value) return; // prevent spam click

    isToggleLocked.value = true;

    final index = habits.indexWhere((habit) => habit.id == id);
    if (index == -1) return;
    habits[index].isCompleted = !habits[index].isCompleted;
    completion[id] = !(completion[id] ?? false);
    completedHabits = completion.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();
    if (completedHabits.length == habits.length) {
      todayHabitsCompleted = true;
    } else {
      todayHabitsCompleted = false;
    }
    updateProgressAndPoints(id);
    await _dashboardControllerDb.updateHabitToggle(
      id,
      habits[index].isCompleted,
    );
    await saveUserProgress();
    isToggleLocked.value = false;
    await analyticsController.refreshData();
    await profileController.refreshProfile();
  }

  void updateProgressAndPoints(String id) {
    updateProgress();
    updatePoints(id);
  }

  void updateProgress() {
    habits.isEmpty
        ? 0
        : todayProgress.value = ((completedHabits.length / habits.length) * 100)
              .round();
  }

  void updatePoints(String id) async {
    if (completedHabits.contains(id)) {
      points.value = points.value + 1;
    } else if (!completedHabits.contains(id) && points.value > 0) {
      points.value = points.value - 1;
    }
  }

  Future<void> getLastDayPoints() async {
    final lastProgressData = await _dashboardControllerDb.getLastProgress(
      _getDateId(),
    );
    if (lastProgressData != null) {
      yesterdayPoints = lastProgressData.points;
    } else {
      print("No progress data found for yesterday.");
    }
  }

  Future<void> getYesterdayStreak() async {
    final yesterdayProgressData = await _dashboardControllerDb.getProgress(
      _getDateId(offsetDays: -1),
    );
    if (yesterdayProgressData != null) {
      yesterdayStreak = yesterdayProgressData.streak;
    } else {
      print("No progress data found for yesterday.");
    }
  }

  void updateStreak() async {
    if (todayHabitsCompleted) {
      streak.value = yesterdayStreak + 1;
      tempStreak.value = streak.value;
    } else {
      streak.value = 0;
      tempStreak.value = yesterdayStreak;
    }
  }

  Future<void> getAllTodayHabits() async {
    var loadedHabits = await _dashboardControllerDb.loadAllTodayHabits();
    print("Today's habits loaded in getAllTodayHabits: ${loadedHabits}");
    if (loadedHabits.isNotEmpty) {
      habits.assignAll(loadedHabits);
      completion.clear();
      for (var habit in loadedHabits) {
        completion[habit.id] = habit.isCompleted;
      }
      if (completedHabits.length == habits.length) {
        todayHabitsCompleted = true;
      } else {
        todayHabitsCompleted = false;
      }
      updateStreak();
      updateProgress();
      await saveUserProgress();
    } else {
      print("No habits found in the database.");
      Get.snackbar(
        "error",
        "There was an error loading your habits. Please try again later.",
      );
    }
  }

  String _getDateId({int offsetDays = 0}) {
    final date = DateTime.now().add(Duration(days: offsetDays));
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> saveUserProgress() async {
    final todayDate = DateTime.now();
    final todaydateProgress = _getDateId();
    updateStreak();
    final combinedProgress = DashboardModel(
      date: todayDate,
      todayProgress: todayProgress.value,
      streak: streak.value,
      points: points.value,
      completedHabits: completedHabits.toList(),
      todayHabitsCompleted: todayHabitsCompleted,
    );
    print(
      "Combined progress object created in saveUserProgress: ${combinedProgress}",
    );
    try {
      await _dashboardControllerDb.saveUserProgress(
        combinedProgress,
        todaydateProgress,
      );
      print("Progress data: ${combinedProgress}");
    } catch (e) {
      print("Error saving user progress: $e");
    }
  }

  Future<void> retrieveUserProgress() async {
    final todayDateString = _getDateId();
    try {
      final todayProgressData = await _dashboardControllerDb.getProgress(
        todayDateString,
      );
      if (todayProgressData != null) {
        todayProgress.value = todayProgressData.todayProgress;
        streak.value = todayProgressData.streak;
        points.value = todayProgressData.points;
        completedHabits = todayProgressData.completedHabits;
        todayHabitsCompleted = todayProgressData.todayHabitsCompleted;
      } else {
        points.value = yesterdayPoints;
        print("No progress data found for today.");
      }
      tempStreak.value = streak.value > yesterdayStreak
          ? streak.value
          : yesterdayStreak;
    } catch (e) {
      print("Error retrieving user progress: $e");
    }
  }

  Future<void> retrieveUserName() async {
    try {
      final String? Username = await _dashboardControllerDb.getUserName();
      if (Username != null) {
        name.value = Username;
      } else {
        print("No user name found in the database.");
        name.value = "john Doe!";
      }
    } catch (e) {
      print("Error retrieving user name: $e");
    }
  }
}
