import 'package:flutter/material.dart';

class HabitConfig {
  static const categories = [
    {"name": "Fitness", "icon": Icons.fitness_center},
    {"name": "Yoga", "icon": Icons.self_improvement},
    {"name": "Health", "icon": Icons.favorite_outline},
    {"name": "Career", "icon": Icons.work_outline},
    {"name": "Finance", "icon": Icons.payments_outlined},
  ];

  static const colors = [
    Color(0xFFBFA47D),
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.purple,
  ];
  static const frequencies = ["Daily", "Weekly", "Monthly"];
}
