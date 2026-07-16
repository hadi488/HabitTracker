import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../main.dart';

class NotificationService {
  /// INIT
  static Future init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    bool? isInitialized = await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
    );
    print("Notification plugin initialized: $isInitialized");

    // 3. Channel Creation (Initialization ke BAAD)
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'habit_v5_unique',
      'Habit Tracker Notifications',
      description: 'Reminder notifications for habits',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    // 4. Permission Request (Optional but recommended here)
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  /// SCHEDULE NOTIFICATION
  static Future scheduleNotification({
    required int id,
    required DateTime dateTime,
    required String habitName,
  }) async {
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          'habit_v5_unique',
          'Habit Tracker Notifications',
          importance: Importance.max,
          priority: Priority.max,
          playSound: true,
          enableVibration: true,
        );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );
    if (Platform.isAndroid) {
      final androidImplementation = flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      // 1. Pehle check karein ke kya permission granted hai
      final bool? canScheduleExactAlarms = await androidImplementation
          ?.canScheduleExactNotifications();

      if (canScheduleExactAlarms == false) {
        print("Exact Alarm Permission missing! Requesting now...");
        // 2. Ye line user ko system settings mein le jayegi
        await androidImplementation?.requestExactAlarmsPermission();
        return; // Permission milne ke baad dobara click karna hoga
      }
    }

    // await flutterLocalNotificationsPlugin.show(
    //   9878,
    //   "drink water",
    //   "drink 3 liters water today",
    //   notificationDetails,
    // );
    print("========== NOTIFICATION DEBUG START ==========");

    DateTime now = DateTime.now();
    DateTime scheduledDate = now.add(Duration(seconds: 30));

    print("Device DateTime.now(): $now");
    print("Scheduled DateTime: $scheduledDate");

    print("Device Timezone Name: ${DateTime.now().timeZoneName}");
    print("Device Timezone Offset: ${DateTime.now().timeZoneOffset}");

    print("tz.local location: ${tz.local}");
    print("tz.local name: ${tz.local.name}");

    var tzNow = tz.TZDateTime.now(tz.local);
    print("TZDateTime.now(): $tzNow");

    var tzScheduled = tz.TZDateTime.from(dateTime, tz.local);

    // 2. SAFETY CHECK: Agar select kiya hua waqt guzar chuka hai (past mein hai),
    // toh usay aglay din par shift kar dein warna notification fire nahi hogi.
    if (tzScheduled.isBefore(tzNow)) {
      tzScheduled = tzScheduled.add(const Duration(days: 1));
      print("Time past mein tha, aglay din ke liye schedule kar diya.");
    }

    print("Final Scheduled TZ Time: $tzScheduled");
    print("Milliseconds now: ${now.millisecondsSinceEpoch}");
    print("Milliseconds scheduled: ${scheduledDate.millisecondsSinceEpoch}");

    print("Seconds difference: ${scheduledDate.difference(now).inSeconds}");

    print("Scheduling notification now...");

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      habitName,
      "complete your habit today",
      tzScheduled,
      notificationDetails,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.wallClockTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );

    print("Notification scheduled successfully");

    var pending = await flutterLocalNotificationsPlugin
        .pendingNotificationRequests();

    print("Total pending notifications: ${pending.length}");

    for (var n in pending) {
      print("Pending ID: ${n.id}, Title: ${n.title}, Body: ${n.body}");
    }

    print("========== NOTIFICATION DEBUG END ==========");
  }
}
