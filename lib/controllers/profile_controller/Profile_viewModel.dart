import 'package:get/get.dart';

import '../../services/profile_controller_db_bridge.dart';

class ProfileController extends GetxController {
  final ProfileControllerDbBridge _bridge =
      Get.find<ProfileControllerDbBridge>();

  var name = "".obs;
  var imageUrl = "".obs;
  var streak = 0.obs;
  var habits = 0.obs;
  var consistency = 68.obs;
  var progress = 0.6.obs;
  var notifications = false.obs;
  var sound = false.obs;

  @override
  void onInit() async {
    super.onInit();
    print("ProfileController initialized in profile viewmodel.dart");
    await refreshProfile();
  }

  Future<void> refreshProfile() async {
    await loadProfile();
    await loadHabits();
    await loadStreak();
  }

  /// toggles
  void toggleDarkMode(bool value) {
    _bridge.updateProfileSettings({"darkMode": value});
  }

  void toggleNotifications() {
    notifications.value = !notifications.value;
    _bridge.updateProfileSettings({"notifications": notifications.value});
  }

  Future<void> loadProfile() async {
    final profile = await _bridge.getProfile();
    print(
      "Profile loaded in profile View model: ${profile != null ? profile.name : "No profile found"}",
    );
    print(
      "image URL in profile view model: ${profile != null ? profile.imageUrl : "No image URL found"}",
    );
    if (profile != null) {
      name.value = profile.name;
      imageUrl.value = profile.imageUrl;
      consistency.value = profile.consistency;
      notifications.value = profile.notifications;
      sound.value = profile.sound;
    }
    print(
      "Profile data updated in profile view model: Name: ${name.value}, Image URL: ${imageUrl.value}",
    );
  }

  Future<void> loadHabits() async {
    var habitscount = await _bridge.getHabits();
    habits.value = habitscount.length;
  }

  String _getDateId({int offsetDays = 0}) {
    final date = DateTime.now().add(Duration(days: offsetDays));
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> loadStreak() async {
    final dateId = _getDateId();
    final progressData = await _bridge.getStreak(dateId);
    print(
      "Progress data loaded in profile view model for date $dateId: ${progressData != null ? "Streak: ${progressData.streak}, Completed Habits: ${progressData.completedHabits.length}" : "No progress data found"}",
    );

    streak.value = progressData?.streak ?? 0;
    consistency.value = progressData?.completedHabits != null
        ? (((progressData!.completedHabits.length) / (habits.value)) * 100)
              .round()
        : 0;
    print(
      "Streak and consistency updated in profile view model: Streak: ${streak.value}, Consistency: ${consistency.value}%",
    );
  }

  Future<void> logOut() async {
    try {
      await _bridge.logOut();
      print("User logged out successfully in profile view model.");
      Get.offAllNamed("/login");
    } catch (e) {
      print("Error during logout in profile view model: $e");
      Get.snackbar("Error", "Failed to log out. Please try again.");
    }
  }
}
