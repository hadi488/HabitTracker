import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:habittracker/data_models/dashboard_model.dart';
import 'package:habittracker/data_models/habit_model.dart';
import 'package:habittracker/database_work/dashboard_db.dart';
import 'package:habittracker/services/habit_model_service.dart';
import 'package:habittracker/services/profile_controller_db_bridge.dart';

class DashboardControllerDb {
  final DashboardDb _db = DashboardDb();
  final HabitService _habitService = HabitService();

  ProfileControllerDbBridge get _profileDbBridge =>
      Get.find<ProfileControllerDbBridge>();

  Map<String, dynamic> progressObjectToMap(DashboardModel progress) {
    return {
      "date": progress.date,
      "todayProgress": progress.todayProgress,
      "streak": progress.streak,
      "points": progress.points,
      "completedHabits": progress.completedHabits,
      "todayHabitsCompleted": progress.todayHabitsCompleted,
    };
  }

  DashboardModel progressMapToObject(Map<String, dynamic> map) {
    return DashboardModel(
      date: (map["date"] as Timestamp).toDate(),
      // ✅ FIX HERE
      todayProgress: map["todayProgress"],
      streak: map["streak"],
      points: map["points"],
      completedHabits: List<String>.from(map["completedHabits"] ?? []),
      todayHabitsCompleted: map["todayHabitsCompleted"] ?? false,
    );
  }

  Future<bool> saveUserProgress(
    DashboardModel progress,
    String todayDate,
  ) async {
    try {
      print("Saving progress start");

      final data = progressObjectToMap(progress);

      await _db.saveProgress(data, todayDate);
      print(data);
      print("Progress saved successfully");
      return true;
    } catch (e, s) {
      print("Error saving progress: $e");
      print(s);
      return false;
    }
  }

  Future<DashboardModel?> getLastProgress(String lastProgressDate) async {
    try {
      final data = await _db.getLastProgress(lastProgressDate);
      print("Raw data retrieved for last progress: $data");
      if (data != null) {
        final progress = progressMapToObject(data.data());
        print("Last progress retrieved successfully: ${progress}");
        return progress;
      } else {
        return null;
      }
    } catch (e) {
      print("Error fetching last progress: $e");
      return null;
    }
  }

  Future<DashboardModel?> getProgress(String progressDate) async {
    try {
      final data = await _db.getProgress(progressDate);
      print("Raw data retrieved for today's progress: $data");
      if (data != null) {
        final progress = progressMapToObject(data);
        print("Today's progress retrieved successfully: ${progress}");
        return progress;
      } else {
        return null;
      }
    } catch (e) {
      print("Error fetching today's progress: $e");
      return null;
    }
  }

  Future<List<HabitModel>> loadAllTodayHabits() async {
    try {
      final habits = await _habitService.getHabits();
      print(
        "Raw habit data retrieved: $habits in loadAllTodayHabits in dashboard_controller_db",
      );
      print("Retrieved habits: $habits");
      return habits;
    } catch (e) {
      print("Error retrieving habits: $e");
      return [];
    }
  }

  Future<bool> updateHabitToggle(String habitId, bool updatedData) async {
    try {
      final success = await _habitService.updateHabitToggle(
        habitId,
        updatedData,
      );
      return success;
    } catch (e) {
      print("Error updating habit: $e");
      return false;
    }
  }

  Future<List<DashboardModel?>> getProgressRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final listOfProgress = await _db.getProgressRange(start, end);
      print("Raw data retrieved for progress range: $listOfProgress");
      final progressList = listOfProgress
          .map((doc) => progressMapToObject(doc.data()))
          .toList();
      print("Progress range retrieved successfully: $progressList");
      return progressList;
    } catch (e) {
      print("Error fetching progress range: $e");
      return [];
    }
  }

  Future<String> getUserName() async {
    try {
      final String name = await _profileDbBridge.getUserName();
      print("User name retrieved successfully: $name");
      return name;
    } catch (e) {
      print("Error fetching user name: $e");
      return "User";
    }
  }
}
