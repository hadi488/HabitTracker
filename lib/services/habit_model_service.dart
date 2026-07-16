// import '../database/habit_db.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:habittracker/data_models/habit_model.dart';
import 'package:habittracker/database_work/habits_db.dart';

class HabitService {
  final HabitDB _db = HabitDB();

  Map<String, dynamic> habitObjectToMap(HabitModel habit) {
    return {
      "notificationId": habit.notificationId is int ? habit.notificationId : 0,
      "id": habit.id,
      "name": habit.name,
      "categoryindex": habit.categoryindex,
      "goal": habit.goal,
      "frequency": habit.frequency,
      "colorIndex": habit.colorIndex,
      "reminderOn": habit.reminderOn,
      "reminderTime": habit.reminderTime,
      "createdAt": habit.createdAt,
      "isCompleted": habit.isCompleted,
    };
  }

  HabitModel habitMapToObject(Map<String, dynamic> map) {
    return HabitModel(
      notificationId: map['notificationId'] is int ? map['notificationId'] : 0,
      id: map["id"],
      name: map["name"],
      categoryindex: map["categoryindex"],
      goal: map["goal"],
      frequency: map["frequency"],
      colorIndex: map["colorIndex"],
      reminderOn: map["reminderOn"],
      reminderTime: (map["reminderTime"] as Timestamp).toDate(),
      createdAt: (map["createdAt"] as Timestamp).toDate(),
      isCompleted: map["isCompleted"],
    );
  }

  Future<bool> saveHabit(HabitModel habit) async {
    print(habit);
    try {
      print("Saving habit start");

      final doc = await _db.createHabitDoc();
      print(doc);

      print("Doc created: ${doc.id}");

      final data = habitObjectToMap(habit);
      print("Data converted to map: $data");
      data["id"] = doc.id;
      print("ID added to data: ${data["id"]}");
      await _db.saveHabit(doc, data);
      print(data);
      print("Habit saved successfully");
      return true;
    } catch (e, s) {
      print("Error saving habit: $e");
      print(s);
      return false;
    }
  }

  Future<List<HabitModel>> getHabits() async {
    try {
      final dataList = await _db.getTodayHabits();
      print("Data list fetched: $dataList");
      final habits = dataList.map((data) => habitMapToObject(data)).toList();
      print("Habits converted to objects: $habits");
      print(habits.map((h) => h.id).toList());
      return habits;
    } catch (e) {
      print("Error fetching habits: $e");
      return [];
    }
  }

  Future<bool> updateHabitToggle(String habitId, bool updatedData) async {
    try {
      print("Updating habit with ID: ${habitId} with data: }");
      await _db.updateHabitToggle(habitId, updatedData);
      print("Habit updated successfully");
      return true;
    } catch (e) {
      print("Error updating habit: $e");
      return false;
    }
  }

  Future<List<HabitModel>> getAllHabits() async {
    try {
      final dataList = await _db.getAllHabits();
      final habits = dataList.map((data) => habitMapToObject(data)).toList();
      print("Data list fetched: $dataList");
      return habits;
    } catch (e) {
      print("Error fetching habits: $e");
      return [];
    }
  }
}
