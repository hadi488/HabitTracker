import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/controllers/profile_controller/Profile_viewModel.dart';
import 'package:habittracker/services/profile_controller_db_bridge.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController {
  final ProfileControllerDbBridge _bridge =
      Get.find<ProfileControllerDbBridge>();
  TextEditingController nameController = TextEditingController();
  final ProfileController _profileViewModel = Get.find<ProfileController>();
  Rx<File?> selectedImage = Rx<File?>(null);
  RxBool isLoading = false.obs;
  String imageUrl = "";
  final picker = ImagePicker();

  /// pick image from gallery
  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      selectedImage.value = File(picked.path);
      print(' in edit profile controller, picked image path: ${picked.path}');
      print(' in edit profile controller, picked image name ${picked.name}');
      print(
        ' in edit profile controller, picked image size ${picked.length().toString()} bytes',
      );
      print(
        ' in edit profile controller, picked image mime type ${picked.mimeType}',
      );
      print(
        ' in edit profile controller, picked image last modified ${picked.lastModified().toString()}',
      );
    }
  }

  /// upload image + update firestore
  Future<void> saveProfile() async {
    isLoading.value = true;
    if (selectedImage.value != null) {
      final uploadedUrl = await _bridge.uploadProfileImage(
        selectedImage.value!,
      );
      if (uploadedUrl != null) imageUrl = uploadedUrl;
      print("Image uploaded in saveProfile, imageUrl: $imageUrl");
      print("uploadedUrl in saveProfile: $uploadedUrl");
    }
    final resultedValue = await updateProfileImageAndName();
    isLoading.value = false;
    print("Profile update result in saveProfile: $resultedValue");
    if (resultedValue) {
      print("Profile updated successfully, imageUrl: $imageUrl");
      Get.back(result: true);
      Get.snackbar("Success", "Profile updated successfully");
    } else {
      Get.snackbar("Error", "Failed to update profile");
    }
  }

  Future<bool> updateProfileImageAndName() async {
    try {
      final oldProfile = await _bridge.getProfile();
      Map<String, dynamic> profileData = {
        "name": nameController.text.trim(),
        "imageUrl": imageUrl.isEmpty ? (oldProfile?.imageUrl ?? "") : imageUrl,
      };
      print(
        "Old profile data: ${oldProfile != null ? oldProfile.name : "No old profile found"}, imageUrl: ${oldProfile != null ? oldProfile.imageUrl : "No old image URL found"}",
      );
      print("Profile data to update: $profileData");
      final resultedValue = await _bridge.updateProfileImageAndName(
        profileData,
      );
      print("Profile save result: $resultedValue");
      return resultedValue;
    } catch (e) {
      print("Error in uploadUserProfileImageAndName: $e");
      return false;
    }
  }
}
