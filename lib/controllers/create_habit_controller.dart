import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/config/habit_config.dart';
import 'package:habittracker/controllers/profile_controller/Profile_viewModel.dart';
import 'package:habittracker/services/habit_model_service.dart';

import '../data_models/habit_model.dart';
import '../services/notifications.dart';

class AddHabitController extends GetxController {
  final ProfileController profileController = Get.find<ProfileController>();

  /// TIMER FOR LIVE CLOCK
  Timer? _clockTimer;
  var time = DateTime.now().obs;
  var isloading = false.obs;
  final HabitService _habitService = HabitService();

  @override
  void onInit() {
    super.onInit();
    setNotificationId();
    _startClockSync();
  }

  /// TEXT FIELD
  final nameController = TextEditingController();
  final goalController = TextEditingController();
  var selectedCategory = 0.obs;
  var selectedColor = 0.obs;
  var selectedFrequency = 0.obs;
  var goal = 1.obs;
  var reminderOn = false.obs;
  var reminderTime = DateTime.now().obs;
  var notificationId = 0; // for scheduling notifications
  TimeOfDay pickedTime = TimeOfDay.now();

  void setNotificationId() {
    notificationId = Random().nextInt(1000000);
  }

  /// toggle reminder ON/OFF
  void reminderToggle(bool value) {
    reminderOn.value = value;

    if (!profileController.notifications.value) {
      Get.snackbar(
        "Notifications Off",
        "Enable notifications in profile first",
      );
      reminderOn.value = false;
      return;
    }

    if (value) {
      _applyPickedTime();
    }
  }

  void setReminderTime(TimeOfDay picked) {
    pickedTime = picked;
    _applyPickedTime();
  }

  /// convert pickedTime → DateTime today
  void _applyPickedTime() {
    final now = DateTime.now();

    reminderTime.value = DateTime(
      now.year,
      now.month,
      now.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  Future<void> _scheduleReminder() async {
    print(
      "Scheduling notification with ID: $notificationId at ${reminderTime.value} for habit: ${nameController.text.trim()}",
    );
    print("Current time: ${DateTime.now()}");
    print("Scheduled time: $reminderTime");
    // ID generate karein

    await NotificationService.scheduleNotification(
      id: notificationId,
      dateTime: reminderTime.value,
      habitName: nameController.text.trim(),
    );
    print("Notification scheduled successfully");
  }

  /// SAVE HABIT

  Future<bool> saveHabit() async {
    if (nameController.text.trim().isEmpty) {
      Get.snackbar("Error", "Habit name required");
      return false;
    }
    setNotificationId();
    print("Generated notification ID: $notificationId");
    final habit = HabitModel(
      id: "",
      notificationId: notificationId,
      name: nameController.text.trim(),
      categoryindex: selectedCategory.value,
      goal: goal.value,
      frequency: HabitConfig.frequencies[selectedFrequency.value],
      colorIndex: selectedColor.value,
      reminderOn: reminderOn.value,
      reminderTime: reminderTime.value,
      createdAt: DateTime.now(),
      isCompleted: false,
    );
    print("printing habit in habit controller${habit}");
    bool result = await _habitService.saveHabit(habit);
    if (result == true &&
        reminderOn.value &&
        profileController.notifications.value) {
      await _scheduleReminder();
    }
    print("Result of saving habit: $result");
    return result;
  }

  /// LIVE CLOCK SYNCED TO REAL MINUTE
  void _startClockSync() {
    final now = DateTime.now();
    final secondsToNextMinute = 60 - now.second;

    Future.delayed(Duration(seconds: secondsToNextMinute), () {
      time.value = DateTime.now();

      _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) {
        time.value = DateTime.now();
      });
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    goalController.dispose();
    _clockTimer?.cancel();
    super.onClose();
  }
}
