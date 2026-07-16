import 'dart:io';

import 'package:get/get.dart';
import 'package:habittracker/controllers/auth_controller/firebase_handler.dart';
import 'package:habittracker/data_models/dashboard_model.dart';
import 'package:habittracker/data_models/habit_model.dart';
import 'package:habittracker/data_models/profile_model.dart';
import 'package:habittracker/database_work/profile_db.dart';
import 'package:habittracker/services/dashboard_controller_db.dart';
import 'package:habittracker/services/habit_model_service.dart';

class ProfileControllerDbBridge {
  ProfileDb _db = ProfileDb();
  HabitService _habitService = HabitService();
  DashboardControllerDb get _dashboardControllerDb =>
      Get.find<DashboardControllerDb>();

  ProfileModel profileFromMap(Map<String, dynamic> map) {
    return ProfileModel(
      name: map["name"] ?? "",
      imageUrl: map["imageUrl"] ?? "",
      consistency: (map["consistency"] ?? 0),
      darkMode: map["darkMode"] ?? true,
      notifications: map["notifications"] ?? true,
      sound: map["sound"] ?? false,
    );
  }

  Map<String, dynamic> profileToMap(ProfileModel profile) {
    return {
      "name": profile.name,
      "imageUrl": profile.imageUrl,
      "consistency": profile.consistency,
      "darkMode": profile.darkMode,
      "notifications": profile.notifications,
      "sound": profile.sound,
    };
  }

  Future<bool> saveProfile(ProfileModel profile) async {
    try {
      final data = profileToMap(profile);
      await _db.saveProfile(data);
      return true;
    } catch (e) {
      print("Error saving profile: $e");
      return false;
    }
  }

  Future<ProfileModel?> getProfile() async {
    try {
      final data = await _db.getProfile();
      if (data != null) {
        print("Profile data fetched in profile controller db: $data");
        return profileFromMap(data);
      } else {
        print("No profile data found in profile controller db:.");
        return null;
      }
    } catch (e) {
      print("Error fetching profile in profile controller db:: $e");
      return null;
    }
  }

  Future<String?> uploadProfileImage(File file) async {
    return await _db.uploadProfileImage(file);
  }

  Future<bool> updateProfileImageAndName(
    Map<String, dynamic> profileData,
  ) async {
    try {
      return await _db.saveProfile(profileData);
    } catch (e) {
      print("Error updating profile image and name: $e");
      return false;
    }
  }

  Future<bool> updateProfileSettings(Map<String, dynamic> settingsData) async {
    try {
      return await _db.saveProfile(settingsData);
    } catch (e) {
      print("Error updating profile settings: $e");
      return false;
    }
  }

  Future<List<HabitModel>> getHabits() async {
    try {
      final habits = await _habitService.getAllHabits();
      return habits;
    } catch (e) {
      print("Error fetching habits in profile controller db bridge: $e");
      return [];
    }
  }

  Future<DashboardModel?> getStreak(String dateId) async {
    try {
      final progress = await _dashboardControllerDb.getProgress(dateId);
      if (progress != null) {
        print(
          "Progress data fetched in profile controller db bridge: $progress",
        );
        return progress;
      } else {
        print("No progress data found in profile controller db bridge.");
        return null;
      }
    } catch (e) {
      print("Error fetching progress in profile controller db bridge: $e");
      return null;
    }
  }

  Future<String> getUserName() async {
    try {
      final profile = await _db.getProfile();
      final profil = profileFromMap(profile!);
      if (profil != null) {
        return profil.name;
      } else {
        return "User";
      }
    } catch (e) {
      print("Error fetching user name: $e");
      return "User";
    }
  }

  Future<void> logOut() async {
    try {
      await signOut();
      print("User logged out successfully");
    } catch (e) {
      print("Error logging out: $e");
    }
  }
}
