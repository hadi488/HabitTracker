import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HabitDB {
  HabitDB._internal();
  static final HabitDB _instance = HabitDB._internal();
  factory HabitDB() => _instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  CollectionReference<Map<String, dynamic>> _habitCollection() {
    final user = _firebaseAuth.currentUser;
    print("Accessing habit collection for user ID: $user.uid");
    print("Collection path: users/${user?.uid}/habits");
    print(
      "Collection reference: ${_firestore.collection("users").doc(user?.uid).collection("habits")}",
    );
    print(_firebaseAuth.currentUser);

    if (user == null) {
      throw Exception("User not logged in");
    }
    return _firestore.collection("users").doc(user.uid).collection("habits");
  }

  Future<DocumentReference<Map<String, dynamic>>> createHabitDoc() async {
    print("Creating new habit document...");
    print("Current user ID: ${_firebaseAuth.currentUser?.uid}");
    return _habitCollection().doc();
  }

  Future<void> saveHabit(
    DocumentReference<Map<String, dynamic>> doc,
    Map<String, dynamic> data,
  ) async {
    try {
      print("Saving habit data: $data to document: ${doc.id}");
      await doc.set(data);
      print("Habit saved successfully");
    } catch (e) {
      print("Error saving habit: $e");
      throw e;
    }
  }

  Future<List<Map<String, dynamic>>> getTodayHabits() async {
    print("Fetching habits for user ID: ${_firebaseAuth.currentUser?.uid}");
    try {
      DateTime now = DateTime.now();
      DateTime start = DateTime(now.year, now.month, now.day);
      DateTime end = start.add(Duration(days: 1));

      QuerySnapshot snapshot = await _habitCollection()
          .where("createdAt", isGreaterThanOrEqualTo: start)
          .where("createdAt", isLessThan: end)
          .get();
      print(
        "Habits fetched successfully: ${snapshot.docs.length} habits found",
      );
      print("Snapshot data: ${snapshot}");
      print("Snapshot docs: ${snapshot.docs}");
      print(
        "First doc data: ${snapshot.docs.map((doc) => doc.data()).toList()}",
      );
      return snapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print("Error fetching habits: $e");
      return [];
    }
  }

  Future<bool> updateHabitToggle(String habitId, bool updatedData) async {
    try {
      print("Updating habit with ID: $habitId with data: $updatedData");
      final update = await _habitCollection().doc(habitId).update({
        "isCompleted": updatedData,
      });
      print("Habit updated successfully");
      return true;
    } catch (e) {
      print("Error updating habit: $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getAllHabits() async {
    print("Fetching habits for user ID: ${_firebaseAuth.currentUser?.uid}");
    try {
      QuerySnapshot snapshot = await _habitCollection().get();
      print(
        "Habits fetched successfully: ${snapshot.docs.length} habits found",
      );
      print("Snapshot data: ${snapshot}");
      print("Snapshot docs: ${snapshot.docs}");
      final habits = snapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
      print("Habits data: $habits");
      return habits;
    } catch (e) {
      print("Error fetching habits: $e");
      return [];
    }
  }
}
