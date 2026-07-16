import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/routes/routes.dart';

import 'firebase_handler.dart';

class LoginController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  var email = '';
  var password = '';
  var isPasswordVisible = false.obs;
  var isLoading = false.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool validateInputs() {
    if (emailController.text.isEmpty) {
      Get.snackbar("Error", "Email is required");
      return false;
    }

    if (passController.text.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return false;
    }

    return true;
  }

  Future<void> login() async {
    if (!validateInputs()) return;
    isLoading.value = true;
    email = emailController.text.trim();
    password = passController.text.trim();
    print("Attempting login with email: $email");
    print("Password length: ${password}");
    final User = await signInWithEmail(email, password);
    print("Login result: $User");
    isLoading.value = false;
    if (User != null) {
      Get.snackbar("Success", "Logged in successfully");
      print("Navigating to main screen...");
      Get.offAllNamed(navbarMainScreenRoute);
    }
  }

  void loginWithApple() {
    print("apple signup ");
  }

  void loginWithGoogle() {
    print('google signup');
  }

  @override
  void onClose() {
    emailController.dispose();
    passController.dispose();
    super.onClose();
  }
}
