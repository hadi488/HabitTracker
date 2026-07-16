import 'package:get/get.dart';
import 'package:habittracker/services/analytics_viewModel_service.dart';

class AnalyticsViewmodel extends GetxController {
  final AnalyticsViewmodelService _analyticsService =
      AnalyticsViewmodelService();
  var completedHabits = 0.obs;
  var missedHabits = 0.obs;
  var totalHabits = 0.obs;
  var completionRate = 0.obs;
  var weekSelected = true.obs;
  var monthSelected = false.obs;
  var todayDay = "".obs;
  var weeklyProgress =
      <String, int>{}.obs; // Example: {'Mon': 3, 'Tue': 2, ...}
  var monthlyProgress =
      <String, int>{}.obs; // Example: {'Week 1': 10, 'Week 2': 15, ...}

  @override
  void onInit() {
    super.onInit();
    todayDayOfWeek();
    refreshData();
  }

  Future<void> refreshData() async {
    await fetchAnalyticsData();
    await loadWeeklyProgress();
    await loadMonthlyProgress();
  }

  void todayDayOfWeek() {
    DateTime now = DateTime.now();
    const weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    todayDay.value = weekDays[now.weekday - 1];
  }

  var selectedIndex = 0.obs;

  void onItemTapped(int index) {
    selectedIndex.value = index;
    if (index == 0) {
      weekSelected.value = true;
      monthSelected.value = false;
    } else {
      weekSelected.value = false;
      monthSelected.value = true;
    }
  }

  Map<String, int> generateLast7Days() {
    Map<String, int> data = {};
    DateTime now = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      DateTime date = DateTime(
        now.year,
        now.month,
        now.day,
      ).subtract(Duration(days: i));

      String key =
          "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      data[key] = 0;
    }
    print("Generated last 7 days data: $data");
    print("Today's date key $data");
    return data;
  }

  Future<void> loadWeeklyProgress() async {
    DateTime now = DateTime.now();
    DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59);
    DateTime start = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 6));
    print("Loading weekly progress from $start to $end");

    try {
      final progressList = await _analyticsService.fetchDashboardData(
        start,
        end,
      );
      print("Raw progress data retrieved for weekly progress: $progressList");
      Map<String, int> dateMap = generateLast7Days();
      print("Initial date map with last 7 days: $dateMap");
      // 2️⃣ Override with actual data
      for (var doc in progressList) {
        DateTime date = doc!.date;
        print(
          "Processing progress document for date: $date with progress: ${doc.todayProgress}",
        );
        String key =
            "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
        print("Generated key for progress document: $key");
        dateMap[key] = doc.todayProgress;
        print("Updated date map after processing document: $dateMap");
      }

      Map<String, int> finalWeekMap = {};

      final daysOfWeek = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

      for (var entry in dateMap.entries) {
        DateTime date = DateTime.parse(entry.key);
        int progress = entry.value;
        print(
          "Mapping date ${entry.key} to day of week with progress: $progress",
        );
        print(
          "date.weekday: ${date.weekday}, daysOfWeek[date.weekday - 1]: ${daysOfWeek[date.weekday - 1]}",
        );

        String dayOfWeek = daysOfWeek[date.weekday - 1];
        print(
          "Mapped date ${entry.key} to day of week: $dayOfWeek with progress: $progress",
        );
        print("dayOfWeek: $dayOfWeek, progress: $progress");
        finalWeekMap[dayOfWeek] = progress;
        print(
          "Updated final week map after mapping date ${entry.key}: $finalWeekMap",
        );
      }

      weeklyProgress.value = finalWeekMap;
      print("Final weekly progress map: $weeklyProgress");
    } catch (e) {
      print(e);
    }
  }

  Future<void> loadMonthlyProgress() async {
    DateTime now = DateTime.now();
    DateTime start = DateTime(now.year, now.month, 1);
    DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59);
    try {
      final progressList = await _analyticsService.fetchDashboardData(
        start,
        end,
      );
      Map<int, int> dayProgress = {};
      for (int i = 1; i <= now.day; i++) {
        dayProgress[i] = 0;
      }
      for (var doc in progressList) {
        DateTime date = doc!.date;
        int day = date.day;

        if (dayProgress.containsKey(day)) {
          dayProgress[day] = doc.todayProgress;
        }
      }

      Map<String, int> finalMonthMap = {};

      int week = 1;
      int sum = 0;
      int count = 0;

      for (int day = 1; day <= now.day; day++) {
        sum += dayProgress[day]!;
        count++;

        // every 7 days OR last day of month till today
        if (count == 7 || day == now.day) {
          int avg = count > 0 ? (sum / count).round() : 0;

          finalMonthMap["Week $week"] = avg;

          week++;
          sum = 0;
          count = 0;
        }
      }

      monthlyProgress.value = finalMonthMap;
    } catch (e) {
      print("Monthly analytics error: $e");
    }
  }

  Future<void> fetchAnalyticsData() async {
    try {
      final analyticsData = await _analyticsService.fetchAnalyticsData();
      final completedHabitsList = analyticsData
          .where((habit) => habit.isCompleted == true)
          .toList();
      final missedHabitsList = analyticsData
          .where((habit) => habit.isCompleted == false)
          .toList();
      completedHabits.value = completedHabitsList.length;
      missedHabits.value = missedHabitsList.length;
      totalHabits.value = analyticsData.length;
      completionRate.value = totalHabits.value > 0
          ? ((completedHabits.value / totalHabits.value) * 100).round()
          : 0;
    } catch (e) {
      // Handle any errors that occur during data fetching
      print('Error fetching analytics data: $e');
    }
  }
}
