import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/config/habit_config.dart';

import '../../controllers/create_habit_controller.dart';
import '../../controllers/dashboard_controller/dashboard_controller.dart';

class AddHabitScreen extends StatelessWidget {
  AddHabitScreen({super.key});
  final controller = Get.put(AddHabitController());
  static const primary = Color(0xFFBFA47D);
  static const primaryDark = Color(0xFFA38B68);
  static const bgDark = Color(0xFF1C1A16);
  static const surfaceDark = Color(0xFF24211D);

  // void showNotificationDetails() async {
  //   await flutterLocalNotificationsPlugin.cancelAll();
  // if (Platform.isAndroid) {
  //   final androidImplementation = flutterLocalNotificationsPlugin
  //       .resolvePlatformSpecificImplementation<
  //         AndroidFlutterLocalNotificationsPlugin
  //       >();
  //
  //   // 1. Pehle check karein ke kya permission granted hai
  //   final bool? canScheduleExactAlarms = await androidImplementation
  //       ?.canScheduleExactNotifications();
  //
  //   if (canScheduleExactAlarms == false) {
  //     print("Exact Alarm Permission missing! Requesting now...");
  //     // 2. Ye line user ko system settings mein le jayegi
  //     await androidImplementation?.requestExactAlarmsPermission();
  //     return; // Permission milne ke baad dobara click karna hoga
  //   }
  // }
  // AndroidNotificationDetails androidNotificationDetails =
  //     AndroidNotificationDetails(
  //       'habit_v5_unique',
  //       'Habit Tracker Notifications',
  //       importance: Importance.max,
  //       priority: Priority.max,
  //       playSound: true,
  //       enableVibration: true,
  //     );
  // NotificationDetails notificationDetails = NotificationDetails(
  //   android: androidNotificationDetails,
  // );
  // // await flutterLocalNotificationsPlugin.show(
  // //   9878,
  // //   "drink water",
  // //   "drink 3 liters water today",
  // //   notificationDetails,
  // // );
  // print("========== NOTIFICATION DEBUG START ==========");
  //
  // DateTime now = DateTime.now();
  // DateTime scheduledDate = now.add(Duration(seconds: 30));
  //
  // print("Device DateTime.now(): $now");
  // print("Scheduled DateTime: $scheduledDate");
  //
  // print("Device Timezone Name: ${DateTime.now().timeZoneName}");
  // print("Device Timezone Offset: ${DateTime.now().timeZoneOffset}");
  //
  // print("tz.local location: ${tz.local}");
  // print("tz.local name: ${tz.local.name}");
  //
  // var tzNow = tz.TZDateTime.now(tz.local);
  // print("TZDateTime.now(): $tzNow");
  //
  // var tzScheduled = tz.TZDateTime.now(
  //   tz.local,
  // ).add(const Duration(seconds: 30));
  // print("Converted TZDateTime.from(): $tzScheduled");
  //
  // print("Milliseconds now: ${now.millisecondsSinceEpoch}");
  // print("Milliseconds scheduled: ${scheduledDate.millisecondsSinceEpoch}");
  //
  // print("Seconds difference: ${scheduledDate.difference(now).inSeconds}");
  //
  // print("Scheduling notification now...");
  //
  // await flutterLocalNotificationsPlugin.zonedSchedule(
  //   9,
  //   "walk",
  //   "walk today 90 minutes",
  //   tzScheduled,
  //   notificationDetails,
  //   uiLocalNotificationDateInterpretation:
  //       UILocalNotificationDateInterpretation.wallClockTime,
  //   androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  // );
  //
  // print("Notification scheduled successfully");
  //
  // var pending = await flutterLocalNotificationsPlugin
  //     .pendingNotificationRequests();
  //
  // print("Total pending notifications: ${pending.length}");
  //
  // for (var n in pending) {
  //   print("Pending ID: ${n.id}, Title: ${n.title}, Body: ${n.body}");
  // }
  //
  // print("========== NOTIFICATION DEBUG END ==========");
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _header(context),
            Expanded(
              child: SingleChildScrollView(
                padding: SDP.padding(horizontal: 16, top: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title(context, "Habit Name"),
                    _habitField(context),
                    SizedBox(height: SDP.sdp(20)),
                    _title(context, "Category"),
                    SizedBox(height: SDP.sdp(5)),
                    _categoryRow(context),
                    SizedBox(height: SDP.sdp(20)),
                    _title(context, "Theme Color"),
                    SizedBox(height: SDP.sdp(5)),
                    _colorRow(context),
                    SizedBox(height: SDP.sdp(20)),
                    _reminderCard(context),
                    SizedBox(height: SDP.sdp(20)),
                    _timeButton(context),
                    SizedBox(height: SDP.sdp(100)),
                  ],
                ),
              ),
            ),
            _bottomButton(),
            // ElevatedButton(
            //   onPressed: showNotificationDetails,
            //   child: const Text(
            //     "timing Test Notification",
            //     style: TextStyle(color: Colors.black),
            //   ),
            // ),
            // SizedBox(height: SDP.sdp(10)),
            // ElevatedButton(
            //   onPressed: showNotificationDetails,
            //   child: const Text(
            //     "instant Test Notification",
            //     style: TextStyle(color: Colors.black),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================

  Widget _header(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: SDP.padding(horizontal: 16, vertical: 10),
      child: Text(
        "Create New Habit",
        style: theme.textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: SDP.fontSdp(14),
        ),
      ),
    );
  }

  // ================= INPUT =================

  Widget _habitField(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: _pressed(context, radius: 17),
      child: TextField(
        controller: controller.nameController,
        style: theme.textTheme.bodyMedium!.copyWith(
          fontSize: SDP.fontSdp(12),
          color: theme.colorScheme.onSurface.withOpacity(0.7),
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          hintText: "Morning Meditation",
          hintStyle: theme.textTheme.bodyMedium!.copyWith(
            fontSize: SDP.fontSdp(12),
          ),
          border: InputBorder.none,
          contentPadding: SDP.padding(horizontal: 20, vertical: 14),
        ),
      ),
    );
  }

  // ================= CATEGORY =================

  Widget _categoryRow(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: SDP.sdp(67),
      child: Obx(() {
        // 👇 THIS LINE FORCES GetX TO REGISTER THE RX
        final selectedIndex = controller.selectedCategory.value;
        print("Selected category index: $selectedIndex"); // Debug print
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: HabitConfig.categories.length,
          itemBuilder: (context, index) {
            final category = HabitConfig.categories[index]['name'] as String;
            print("Category at index $index: $category"); // Debug print
            final iconData = HabitConfig.categories[index]['icon'] as IconData;
            print(
              "IconData for category '$category': $iconData",
            ); // Debug print
            final isSelected = selectedIndex == index;
            print(
              "Is category '$category' selected? $isSelected",
            ); // Debug print
            return _CategoryItem(
              context,
              category,
              iconData,
              selected: isSelected,
              onTap: () => controller.selectedCategory.value = index,
            );
          },
        );
      }),
    );
  }

  // ================= COLOR =================

  Widget _colorRow(BuildContext context) {
    return SizedBox(
      height: SDP.sdp(33),
      child: Obx(() {
        final selectedIndex = controller.selectedColor.value;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(HabitConfig.colors.length, (index) {
            final color = HabitConfig.colors[index];
            final isSelected = selectedIndex == index;

            return _colorDot(
              color,
              selected: isSelected,
              onTap: () => controller.selectedColor.value = index,
            );
          }),
        );
      }),
    );
  }

  // ================= REMINDER =================

  Widget _reminderCard(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: _raised(context, radius: 30),
      padding: SDP.padding(all: 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.notifications,
                    color: theme.colorScheme.secondary,
                    size: SDP.sdp(20),
                  ),
                  SizedBox(width: SDP.sdp(6)),
                  Text(
                    "Reminder",
                    style: theme.textTheme.titleSmall!.copyWith(
                      fontSize: SDP.fontSdp(11),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: SDP.sdp(6)),
              Text(
                "Get notified to stay on track",
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                  fontSize: SDP.fontSdp(11),
                ),
              ),
              Obx(
                () => Text(
                  "Reminder set at ${controller.reminderTime.value.hour}:${controller.reminderTime.value.minute.toString().padLeft(2, '0')}",
                  style: TextStyle(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                    fontSize: SDP.fontSdp(9),
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Obx(
            () => Switch(
              value: controller.reminderOn.value,
              focusColor: theme.primaryColor,
              onChanged: (value) {
                controller.reminderToggle(value);
                print("Reminder toggled: $value"); // Debug print
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= TIME BUTTON =================

  Widget _timeButton(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Obx(() {
        final time = TimeOfDay.fromDateTime(controller.time.value);

        final formatted =
            "${time.hourOfPeriod.toString().padLeft(2, '0')}:"
            "${time.minute.toString().padLeft(2, '0')} "
            "${time.period == DayPeriod.am ? "AM" : "PM"}";

        return GestureDetector(
          onTap: () async {
            final picked = await showTimePicker(
              context: Get.context!,
              initialTime: TimeOfDay.fromDateTime(controller.time.value),
              barrierColor: theme.colorScheme.onPrimary,
              builder: (context, child) {
                final isDark = theme.brightness == Brightness.dark;

                return Theme(
                  data: theme.copyWith(
                    colorScheme: theme.colorScheme.copyWith(
                      primary: isDark
                          ? theme.colorScheme.primary.withOpacity(0.4)
                          : theme.colorScheme.primary, // header color
                      onPrimary: theme.colorScheme.onSurface,
                      surface: theme.colorScheme.surface,
                      onSurface: theme.colorScheme.secondary,
                    ),
                    timePickerTheme: TimePickerThemeData(
                      hourMinuteColor: isDark
                          ? theme.colorScheme.primary.withOpacity(0.4)
                          : theme.colorScheme.primary,
                      hourMinuteTextColor: theme.colorScheme.onSurface,
                      dialHandColor: isDark
                          ? theme.colorScheme.primary.withOpacity(0.4)
                          : theme.colorScheme.primary,
                      dialTextColor: theme.colorScheme.secondary,
                      dayPeriodColor: isDark
                          ? theme.colorScheme.primary.withOpacity(0.4)
                          : theme.colorScheme.primary,
                    ),
                  ),
                  child: child!,
                );
              },
            );

            if (picked != null) {
              controller.setReminderTime(picked);
            }

            print("Picked time: $picked");
          },
          child: Container(
            padding: SDP.padding(horizontal: 24, vertical: 10),
            decoration: _pressed(context, radius: 30),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formatted,
                  style: TextStyle(
                    color: theme.colorScheme.secondary,
                    fontSize: SDP.fontSdp(12),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: SDP.sdp(6)),
                Icon(
                  Icons.edit,
                  color: theme.colorScheme.secondary,
                  size: SDP.sdp(14),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // ================= BOTTOM BUTTON =================

  Widget _bottomButton() {
    var returnValue = false;
    return Obx(
      () => GestureDetector(
        onTap: controller.isloading.value
            ? null
            : () async {
                controller.isloading.value = true;
                returnValue = await controller.saveHabit();

                if (returnValue) {
                  // update global state
                  final dashboard = Get.find<DashboardController>();
                  await dashboard.getAllTodayHabits();
                  // dashboard.retrieveUserProgress();
                  Get.back(result: true);
                  Get.snackbar(
                    "Habit Created",
                    "Your new habit has been added to your dashboard!",
                    backgroundColor: surfaceDark,
                    colorText: Colors.white,
                  );
                } else {
                  Get.snackbar(
                    "Error",
                    "Failed to create habit. Please try again.",
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
                controller.isloading.value = false;
                print("Save habit result: $returnValue"); // Debug print
                print("Create Habit button tapped"); // Debug print
              },
        child: Container(
          padding: SDP.padding(all: 20),
          child: Container(
            height: SDP.sdp(50),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SDP.sdp(18)),
              gradient: const LinearGradient(
                colors: [primary, Color(0xFFCBB28D)],
              ),
            ),
            child: Center(
              child: controller.isloading.value
                  ? SizedBox(
                      width: SDP.sdp(18),
                      height: SDP.sdp(18),
                      child: CircularProgressIndicator(
                        color: surfaceDark,
                        strokeWidth: 2,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check,
                          color: surfaceDark,
                          size: SDP.sdp(18),
                        ),
                        SizedBox(width: SDP.sdp(6)),
                        Text(
                          "Create Habit",
                          style: TextStyle(
                            color: surfaceDark,
                            fontWeight: FontWeight.bold,
                            fontSize: SDP.fontSdp(13),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= DECORATIONS =================

  BoxDecoration _raised(BuildContext context, {double radius = 22}) {
    final theme = Theme.of(context);
    return BoxDecoration(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.onSurface.withOpacity(0.05),
          offset: const Offset(4, 4),
          blurRadius: 10,
        ),
        BoxShadow(
          color: theme.colorScheme.onPrimary.withOpacity(0.08),
          offset: Offset(-4, -4),
          blurRadius: 10,
        ),
      ],
    );
  }

  BoxDecoration _pressed(BuildContext context, {double radius = 22}) =>
      BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
            offset: Offset(2, 2),
            blurRadius: 4,
          ),
          BoxShadow(
            color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.1),
            offset: Offset(-2, -2),
            blurRadius: 4,
          ),
        ],
      );

  Widget _neuButton(
    BuildContext context,
    IconData icon, {
    bool small = false,
    bool primaryColor = false,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: small ? SDP.sdp(28) : SDP.sdp(30),
        height: small ? SDP.sdp(28) : SDP.sdp(30),
        decoration: _raised(context, radius: SDP.sdp(20)),
        child: Icon(
          icon,
          size: SDP.sdp(14),
          color: primaryColor
              ? theme.colorScheme.secondary
              : theme.colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _freqBtn(BuildContext context, String t, bool active, onTap) {
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: SDP.margin(right: 10),
          padding: SDP.padding(vertical: 10),
          decoration: active
              ? BoxDecoration(
                  gradient: LinearGradient(
                    colors: [theme.colorScheme.primary, Color(0xFFA38B68)],
                  ),
                  borderRadius: BorderRadius.circular(SDP.sdp(14)),
                )
              : null,
          alignment: Alignment.center,
          child: Text(
            t,
            style: TextStyle(
              color: active
                  ? theme.colorScheme.onSurface
                  : theme.colorScheme.onSurface.withOpacity(0.5),
              fontWeight: FontWeight.bold,
              fontSize: SDP.fontSdp(11),
            ),
          ),
        ),
      ),
    );
  }

  Widget _colorDot(Color c, {bool selected = false, onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: SDP.margin(right: 12),
        width: SDP.sdp(30),
        height: SDP.sdp(30),
        decoration: BoxDecoration(
          color: c,
          shape: BoxShape.circle,
          boxShadow: selected
              ? [BoxShadow(color: c.withOpacity(.6), blurRadius: 12)]
              : null,
        ),
      ),
    );
  }

  Widget _title(BuildContext context, String t) => Padding(
    padding: SDP.padding(bottom: 8),
    child: Text(
      t.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall!.copyWith(
        fontSize: SDP.fontSdp(10),
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

class _CategoryItem extends StatelessWidget {
  BuildContext context;
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  _CategoryItem(
    this.context,
    this.label,
    this.icon, {
    this.selected = false,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFFBFA47D);
    const surfaceDark = Color(0xFF24211D);
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: SDP.padding(right: 10),
        child: Column(
          children: [
            Container(
              width: SDP.sdp(40),
              height: SDP.sdp(40),
              decoration: BoxDecoration(
                gradient: selected
                    ? LinearGradient(
                        colors: [theme.colorScheme.primary, Color(0xFFA38B68)],
                      )
                    : null,
                color: selected ? null : theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(SDP.sdp(14)),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.onSurface.withOpacity(0.05),
                    offset: Offset(4, 4),
                    blurRadius: 8,
                  ),
                  BoxShadow(
                    color: theme.colorScheme.onPrimary.withOpacity(0.08),
                    offset: Offset(-4, -4),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Icon(
                icon,
                size: SDP.sdp(18),
                color: selected
                    ? theme.colorScheme.onSurface
                    : theme.colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
            SizedBox(height: SDP.sdp(8)),
            Text(
              label,
              style: TextStyle(
                color: selected ? theme.colorScheme.secondary : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: SDP.fontSdp(10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
