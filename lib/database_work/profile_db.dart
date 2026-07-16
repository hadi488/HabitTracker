import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileDb {
  ProfileDb._internal();
  static final ProfileDb _instance = ProfileDb._internal();
  factory ProfileDb() => _instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  DocumentReference<Map<String, dynamic>> _userDoc() {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User not logged in");

    return _firestore.collection("users").doc(user.uid);
  }

  /// SAVE PROFILE
  Future<bool> saveProfile(Map<String, dynamic> data) async {
    try {
      await _userDoc().set(data, SetOptions(merge: true));
      return true;
    } catch (e) {
      print("Profile save error: $e");
      return false;
    }
  }

  /// GET PROFILE
  Future<Map<String, dynamic>?> getProfile() async {
    try {
      final doc = await _userDoc().get();
      return doc.data();
    } catch (e) {
      print("Profile fetch error: $e");
      return null;
    }
  }

  Future<String?> uploadProfileImage(File file) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final supabase = Supabase.instance.client;

      final ext = p.extension(file.path);
      final fileName = "${user.uid}${ext}";
      final path = "profile_images/$fileName";

      // upload file
      await supabase.storage
          .from('habit_tracker')
          .upload(path, file, fileOptions: const FileOptions(upsert: true));

      // get public URL
      final imageUrl = supabase.storage
          .from('habit_tracker')
          .getPublicUrl(path);

      final freshUrl = "$imageUrl?t=${DateTime.now().millisecondsSinceEpoch}";
      print("Supabase image uploaded, URL: $imageUrl");
      print("Supabase image uploaded, fresh URL with timestamp: $freshUrl");
      return freshUrl;
    } catch (e) {
      print("Supabase image upload error: $e");
      return null;
    }
  }
}
