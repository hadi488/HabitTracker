import 'package:flutter/material.dart';

class HabitProgressScreen extends StatefulWidget {
  const HabitProgressScreen({super.key});

  @override
  State<HabitProgressScreen> createState() => _HabitProgressScreenState();
}

class _HabitProgressScreenState extends State<HabitProgressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1d1a16),
      body: Center(
        child: Text(
          "Habit Progress Screen",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
