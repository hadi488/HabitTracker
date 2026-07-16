import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/screens/profile_screens/profile_screen.dart';
import 'package:habittracker/screens/working_screens/analytics_screen.dart';
import 'package:habittracker/screens/working_screens/community_screen.dart';
import 'package:habittracker/screens/working_screens/creating_habit_screen.dart';
import 'package:habittracker/screens/working_screens/dasboard_screen.dart';

import '../Ui_helper_widgets/bottom_navbar.dart';
import '../controllers/bottom_nav_controller.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final NavController navController = Get.put(NavController());

  Widget getScreen(int index) {
    switch (index) {
      case 0:
        return DashboardScreen();
      case 1:
        return AnalyticsScreen();
      case 2:
        return AddHabitScreen();
      case 3:
        return CommunityScreen();
      case 4:
        return ProfileScreen();
      default:
        return DashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: PageView.builder(
        controller: navController.pageController,
        onPageChanged: navController.onPageChanged,
        itemCount: 5,
        itemBuilder: (context, index) {
          return getScreen(index);
        },
      ),

      bottomNavigationBar: SafeArea(
        minimum: SDP.padding(bottom: 10),
        child: Padding(
          padding: SDP.padding(horizontal: 12),
          child: Container(
            padding: SDP.padding(vertical: 2, horizontal: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.onPrimaryContainer,
              border: Border.all(color: theme.colorScheme.surface, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: bottomNavBar(context),
          ),
        ),
      ),
    );
  }
}
