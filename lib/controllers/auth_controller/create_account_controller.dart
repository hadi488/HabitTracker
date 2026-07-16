import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/controllers/auth_controller/firebase_handler.dart';
import 'package:habittracker/routes/routes.dart';

class CreateAccountController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  var email = '';
  var password = '';
  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;
  var isLoading = false.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPassword() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  bool validateInputs() {
    if (nameController.text.isEmpty) {
      Get.snackbar("Error", "Name is required");
      return false;
    }

    if (emailController.text.isEmpty) {
      Get.snackbar("Error", "Email is required");
      return false;
    }

    if (passController.text.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return false;
    }

    if (confirmPassController.text.isEmpty) {
      Get.snackbar("Error", "Confirm Password is required");
      return false;
    }

    if (passController.text != confirmPassController.text) {
      Get.snackbar("Error", "Passwords do not match");
      return false;
    }

    return true;
  }

  Future<void> signup() async {
    if (!validateInputs()) return;
    isLoading.value = true;
    email = emailController.text.trim();
    password = passController.text.trim();
    final user = await signUpwithEmail(email, password);
    isLoading.value = false;
    if (user != null) {
      // Optionally, you can update the user's display name here using user.updateDisplayName(nameController.text.trim());
      Get.offAllNamed(loginRoute); // Navigate to main app screen
    }
  }

  void signUpWithGoogle() {
    print('google signup');
  }

  void signUpWithApple() {
    print('apple signup');
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    super.onClose();
  }
}
