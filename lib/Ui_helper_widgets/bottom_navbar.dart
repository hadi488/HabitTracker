import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/bottom_nav_controller.dart';

Widget bottomNavBar(BuildContext? context) {
  final navController = Get.find<NavController>();
  return Obx(() {
    final theme = Theme.of(context!);
    final selectedAdd = navController.currentIndex.value == 2;
    final addIconColor = selectedAdd ? Colors.black45 : Colors.white54;
    final addContainerColor = selectedAdd
        ? theme.colorScheme.secondary
        : Colors.black.withValues(alpha: 0.5);

    return Container(
      padding: SDP.padding(vertical: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(context, Icons.home, "Home", 0, navController),
          _item(context, Icons.bar_chart, "Analytics", 1, navController),

          /// center add button
          GestureDetector(
            onTap: () => navController.changeTab(2),
            child: Container(
              padding: SDP.padding(all: 5),
              decoration: BoxDecoration(
                color: addContainerColor,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Icon(Icons.add, color: addIconColor, size: SDP.sdp(25)),
            ),
          ),

          _item(context, Icons.group, "Community", 3, navController),
          _item(context, Icons.person, "Profile", 4, navController),
        ],
      ),
    );
  });
}

Widget _item(
  BuildContext? context,
  IconData icon,
  String label,
  int index,
  NavController navController,
) {
  final theme = Theme.of(context!);
  final selected = navController.currentIndex.value == index;
  final color = selected
      ? theme.colorScheme.secondary
      : theme.colorScheme.onSurface;

  return Expanded(
    // 🔹 gives equal width to each tab
    child: GestureDetector(
      behavior: HitTestBehavior.opaque, // 🔹 makes empty space clickable
      onTap: () => navController.changeTab(index),
      child: SizedBox(
        height: SDP.sdp(60), // 🔹 bigger tap area
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: SDP.sdp(18)),
            SizedBox(height: SDP.sdp(4)),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: SDP.fontSdp(8),
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
