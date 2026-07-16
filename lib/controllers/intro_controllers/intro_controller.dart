import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/routes/routes.dart';

class IntroController extends GetxController {
  PageController pageController = PageController();

  var currentIndex = 0.obs;
  int? totalPages;
  void setPages(int pagesLength) {
    totalPages = pagesLength;
  }

  void next() {
    if (currentIndex.value < totalPages! - 1) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Get.toNamed(registerRoute);
    }
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void skip() {
    Get.toNamed(registerRoute);
  }
}
