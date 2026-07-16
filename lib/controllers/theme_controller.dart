import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final box = GetStorage();

  var isDarkMode = false.obs;
  var isSystemTheme = false.obs;

  @override
  void onInit() {
    super.onInit();

    isDarkMode.value = box.read('isDarkMode') ?? false;
    isSystemTheme.value = box.read('isSystemTheme') ?? false;

    _applyTheme();
  }

  void toggleDarkMode() {
    isDarkMode.value = !isDarkMode.value;
    box.write('isDarkMode', isDarkMode.value);
    _applyTheme();
  }

  void toggleSystemTheme() {
    isSystemTheme.value = !isSystemTheme.value;
    box.write('isSystemTheme', isSystemTheme.value);
    _applyTheme();
  }

  void _applyTheme() {
    if (isSystemTheme.value) {
      Get.changeThemeMode(ThemeMode.system);
    } else {
      Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    }
  }
}
