import 'package:employee_attendance_app/Features/home/presentation/views/widgets/today_screen_body.dart';
import 'package:flutter/material.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:const TodayScreenBody(),
    );
  }
}