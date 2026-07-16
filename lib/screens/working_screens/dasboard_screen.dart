import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/Ui_helper_widgets/list_tile.dart';
import 'package:habittracker/Ui_helper_widgets/stat_cards.dart';
import 'package:habittracker/config/habit_config.dart';
import 'package:habittracker/controllers/dashboard_controller/dashboard_controller.dart';

import '../../controllers/bottom_nav_controller.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});
  final DashboardController controller = Get.find<DashboardController>();
  final navbarMainScreenController = Get.find<NavController>();
  @override
  Widget build(BuildContext context) {
    double h = SDP.height;
    double w = SDP.width;
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SDP.sdp(50)),
        ),
        backgroundColor: theme.primaryColor,
        onPressed: () {
          navbarMainScreenController.pageController.jumpToPage(2);
        },
        child: Icon(
          Icons.add,
          color: const Color(0xff1d1a16),
          size: SDP.sdp(18),
        ),
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Padding(
              padding: SDP.padding(horizontal: 2, vertical: 9),
              child: Container(
                margin: SDP.margin(horizontal: 1, bottom: 5),
                padding: SDP.padding(left: 20, right: 20, top: 5, bottom: 20),
                width: w,
                decoration: BoxDecoration(
                  color: theme.appBarTheme.backgroundColor,
                  border: Border(
                    bottom: BorderSide(
                      color: theme.colorScheme.onSurface,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(
                          () => Text(
                            controller.todayDate.value,
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: SDP.fontSdp(9),
                            ),
                          ),
                        ),
                        SizedBox(height: SDP.sdp(4)),
                        Obx(
                          () => RichText(
                            text: TextSpan(
                              text: "Good Morning, ",
                              style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontSize: SDP.fontSdp(16),
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: controller.name.value,
                                  style: TextStyle(
                                    color: theme.colorScheme.secondary,
                                    fontSize: SDP.fontSdp(16),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    GestureDetector(
                      onTap: () {
                        navbarMainScreenController.changeTab(4);
                      },
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xffbfa47d),
                        child: Icon(
                          Icons.person,
                          color: theme.colorScheme.onSurface,
                          size: SDP.sdp(18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // STATS CARDS
            SizedBox(height: SDP.sdp(1)),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: SDP.padding(horizontal: 8, vertical: 5),
                  child: Column(
                    children: [
                      SizedBox(
                        height: SDP.sdp(110),
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: SDP.padding(horizontal: 8),
                          children: [
                            statCard(
                              context: context,
                              title: "Today",
                              icon: Icons.calendar_today,
                              subtitle: "Progress",
                              valueWidget: Obx(
                                () => Text(
                                  "${controller.todayProgress.value} %",
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurface,
                                    fontSize: SDP.fontSdp(18),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            statCard(
                              context: context,
                              title: "Streak",
                              icon: Icons.local_fire_department,
                              subtitle: "Days in a row",
                              iconColor: const Color(0xffe25822),
                              valueWidget: Obx(
                                () => Text(
                                  "${controller.tempStreak.value}",
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurface,
                                    fontSize: SDP.fontSdp(18),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            statCard(
                              context: context,
                              title: "Points",
                              icon: Icons.monetization_on,
                              subtitle: "Total Points",
                              iconColor: const Color(0xfff1c40f),
                              valueWidget: Obx(
                                () => Text(
                                  "${controller.points.value}",
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurface,
                                    fontSize: SDP.fontSdp(18),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: SDP.padding(vertical: 10, horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Your Habits",
                              style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontSize: SDP.fontSdp(13),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "VIEW All",
                                style: TextStyle(
                                  color: theme.colorScheme.secondary,
                                  fontSize: SDP.fontSdp(8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // HABITS LIST
                      Padding(
                        padding: SDP.padding(horizontal: 8),
                        child: Obx(() {
                          final habits = controller.habits;
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: habits.length,
                            itemBuilder: (context, index) {
                              final habit = habits[index];
                              final categoryName =
                                  HabitConfig.categories[habit
                                          .categoryindex]["name"]
                                      as String;
                              final icon =
                                  HabitConfig.categories[habit
                                          .categoryindex]["icon"]
                                      as IconData;
                              return Obx(() {
                                return habitTile(
                                  context: context,
                                  title: habit.name,
                                  category: categoryName,
                                  icon: icon,
                                  isDisabled: controller.isToggleLocked.value,
                                  iconColor:
                                      HabitConfig.colors[habit.colorIndex],
                                  isCompleted:
                                      controller.completion[habit.id] ?? false,
                                  onCheckBoxToggle: () {
                                    controller.toggleHabitCompletion(habit.id);
                                  },
                                );
                              });
                            },
                          );
                        }),
                      ),

                      SizedBox(height: h * 0.1),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
