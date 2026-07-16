import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/intro_controllers/intro_controller.dart';
import 'intro_screen_1.dart';
import 'intro_screen_2.dart';
import 'intro_screen_3.dart';
import 'intro_screen_4.dart';

class IntroScreen extends StatelessWidget {
  IntroScreen({super.key});

  final IntroController controller = Get.put(IntroController());

  final pages = [
    IntroScreen1(),
    IntroScreen2(),
    IntroScreen3(),
    IntroScreen4(),
  ];
  @override
  Widget build(BuildContext context) {
    controller.setPages(pages.length);
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        onPageChanged: controller.onPageChanged,
        children: pages,
      ),
    );
  }
}
