import 'dart:math';

import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/controllers/profile_controller/Profile_viewModel.dart';
import 'package:habittracker/routes/routes.dart';

import '../../controllers/theme_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final controller = Get.find<ProfileController>();
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,

        title: Padding(
          padding: SDP.padding(top: 12, bottom: 8),
          child: Text(
            "Profile & Settings",
            style: theme.appBarTheme.titleTextStyle?.copyWith(
              fontSize: SDP.fontSdp(16),
            ),
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: SDP.padding(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: SDP.sdp(20)),

              /// AVATAR
              Stack(
                alignment: Alignment.center,
                children: [
                  Obx(
                    () => Transform.rotate(
                      angle: -pi / 2,
                      child: Container(
                        width: SDP.sdp(125),
                        height: SDP.sdp(125),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: SweepGradient(
                            colors: [
                              theme.primaryColor,
                              theme.colorScheme.surface,
                            ],
                            stops: [
                              controller.consistency.value / 100,
                              controller.consistency.value / 100,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: SDP.sdp(118),
                    height: SDP.sdp(118),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.scaffoldBackgroundColor,
                    ),
                  ),
                  Obx(
                    () => Container(
                      width: SDP.sdp(110),
                      height: SDP.sdp(110),
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      clipBehavior: Clip.hardEdge,
                      child: controller.imageUrl.value.isNotEmpty
                          ? Image.network(
                              "${controller.imageUrl.value}?t=${DateTime.now().millisecondsSinceEpoch}",
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                print("Error loading profile image: $error");
                                return Image.asset(
                                  "assets/images/defualt_image.png",
                                  fit: BoxFit.cover,
                                );
                              },
                            )
                          : Image.asset(
                              "assets/images/defualt_image.png",
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),

                  Positioned(
                    right: SDP.sdp(15),
                    bottom: 15,
                    child: GestureDetector(
                      onTap: () async {
                        print(
                          "Navigating to update profile screen with image URL: ${controller.imageUrl.value} and name: ${controller.name.value}",
                        );
                        final result = await Get.toNamed(
                          updateProfileRoute,
                          arguments: {
                            "imageUrl": controller.imageUrl.value,
                            "name": controller.name.value,
                          },
                        );
                        if (result == true) {
                          await controller.loadProfile();
                          print(
                            "Profile reloaded after update, new name: ${controller.name.value}, new imageUrl: ${controller.imageUrl.value}",
                          );
                        }
                      },
                      child: Container(
                        padding: SDP.padding(horizontal: 4, vertical: 4),
                        decoration: BoxDecoration(
                          color: theme.primaryColor,
                          borderRadius: BorderRadius.circular(SDP.sdp(30)),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.edit_outlined,
                            size: SDP.sdp(22),
                            color: theme.scaffoldBackgroundColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: SDP.sdp(14)),

              /// NAME
              Obx(
                () => Text(
                  controller.name.value,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: SDP.fontSdp(20),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: SDP.sdp(4)),

              Obx(
                () => Text(
                  "Consistent Achiever • ${controller.streak.value} Day Streak",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: SDP.fontSdp(12),
                    color: theme.colorScheme.onSurface,
                    // color: Colors.grey,
                  ),
                ),
              ),

              SizedBox(height: SDP.sdp(22)),

              /// STATS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(
                    () => _stat(
                      context,
                      "${controller.consistency.value} %",
                      "Consistency",
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: SDP.sdp(22)),
                    width: 1,
                    height: SDP.sdp(30),
                    color: Colors.grey.shade800,
                  ),
                  Obx(
                    () =>
                        _stat(context, "${controller.habits.value}", "Habits"),
                  ),
                ],
              ),

              SizedBox(height: SDP.sdp(30)),

              /// GENERAL SETTINGS
              _section(context, "GENERAL SETTINGS"),
              Obx(
                () => _toggleTile(
                  context,
                  "Dark Mode",
                  Icons.dark_mode,
                  themeController.isDarkMode.value,
                  themeController.toggleDarkMode,
                ),
              ),
              Obx(
                () => _toggleTile(
                  context,
                  "System Theme",
                  Icons.phone_iphone,
                  themeController.isSystemTheme.value,
                  themeController.toggleSystemTheme,
                ),
              ),
              Obx(
                () => _toggleTile(
                  context,
                  "Push Notifications",
                  Icons.notifications,
                  controller.notifications.value,
                  controller.toggleNotifications,
                ),
              ),

              SizedBox(height: SDP.sdp(20)),

              /// LOGOUT
              GestureDetector(
                onTap: () {
                  Get.defaultDialog(
                    backgroundColor: theme.colorScheme.onPrimary,
                    title: "Confirm Logout",
                    middleText: "Are you sure you want to log out?",
                    textCancel: "Cancel",
                    textConfirm: "Log Out",
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: SDP.sdp(16),
                      vertical: SDP.sdp(20),
                    ),
                    confirmTextColor: theme.colorScheme.onSurface,
                    onConfirm: () {
                      controller.logOut();
                    },
                    onCancel: () {
                      Get.back();
                    },
                  );
                },
                child: Container(
                  width: SDP.width,
                  padding: EdgeInsets.symmetric(vertical: SDP.sdp(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: Colors.red, size: SDP.sdp(17)),
                      SizedBox(width: SDP.sdp(6)),
                      Text(
                        "Log Out",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: SDP.fontSdp(13),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: SDP.sdp(10)),

              Text(
                "HabitFlow v2.4.0",
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: SDP.fontSdp(10),
                  color: theme.colorScheme.onSurface,
                ),
              ),

              SizedBox(height: SDP.sdp(40)),
            ],
          ),
        ),
      ),
    );
  }

  /// STAT
  Widget _stat(BuildContext context, String value, String label) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: SDP.fontSdp(18),
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.secondary,
          ),
        ),

        SizedBox(height: SDP.sdp(4)),
        Text(
          label,
          style: TextStyle(
            color: theme.colorScheme.onSurface,
            fontSize: SDP.fontSdp(11),
          ),
        ),
      ],
    );
  }

  /// SECTION TITLE
  Widget _section(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(bottom: SDP.sdp(12)),
        child: Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: SDP.fontSdp(12),
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  /// TOGGLE TILE
  Widget _toggleTile(
    BuildContext context,
    String title,
    IconData icon,
    bool value,
    VoidCallback? onChanged,
  ) {
    final theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: SDP.sdp(14)),
      padding: EdgeInsets.symmetric(
        horizontal: SDP.sdp(14),
        vertical: SDP.sdp(8),
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(SDP.sdp(16)),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.onSurface, size: SDP.sdp(19)),
          SizedBox(width: SDP.sdp(10)),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: SDP.fontSdp(13),
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          Switch(
            focusColor: theme.primaryColor,
            value: value,
            onChanged: (_) {
              onChanged?.call();
            },
          ),
        ],
      ),
    );
  }
}
