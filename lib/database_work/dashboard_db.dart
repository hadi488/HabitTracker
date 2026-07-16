import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardDb {
  DashboardDb._internal();
  static final DashboardDb _instance = DashboardDb._internal();
  factory DashboardDb() => _instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  CollectionReference<Map<String, dynamic>> _dashboardProgressCollection() {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw Exception("User not logged in");
    }
    return _firestore
        .collection("users")
        .doc(user.uid)
        .collection("Progresses");
  }

  Future<bool> saveProgress(Map<String, dynamic> data, String todayDate) async {
    try {
      final doc = _dashboardProgressCollection().doc(todayDate);
      print("Saving progress data to document ${doc.id}...");
      await doc.set(data, SetOptions(merge: true));
      print("Progress saved successfully with data: $data");
      return true;
    } catch (e) {
      print("Error saving progress: $e");
      return false;
    }
  }

  Future<Map<String, dynamic>?> getProgress(String progressDate) async {
    String forDate = progressDate;
    try {
      final doc = await _dashboardProgressCollection().doc(forDate).get();
      if (doc.exists) {
        print("Today's progress fetched successfully: ${doc.data()}");
        return doc.data();
      } else {
        print("No progress found for today.");
        return null;
      }
    } catch (e) {
      print("Error fetching today's progress: $e");
      return null;
    }
  }

  Future<QueryDocumentSnapshot<Map<String, dynamic>>?> getLastProgress(
    String todayDateId,
  ) async {
    try {
      final collection = await _dashboardProgressCollection();

      final snapshot = await collection
          .where(FieldPath.documentId, isLessThan: todayDateId)
          .orderBy(FieldPath.documentId, descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        print("No previous progress found.");
        return null;
      }

      final doc = snapshot.docs.first;

      print("Previous progress fetched: ${doc.data()}");
      return doc;
    } catch (e) {
      print("Error fetching last progress: $e");
      return null;
    }
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getProgressRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final snapshot = await _dashboardProgressCollection()
          .where("date", isGreaterThanOrEqualTo: startDate)
          .where("date", isLessThanOrEqualTo: endDate)
          .get();

      return snapshot.docs;
    } catch (e) {
      print("Error fetching progress range: $e");
      return [];
    }
  }
}
