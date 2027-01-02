import 'package:employee_attendance_app/Features/home/presentation/views/widgets/calendar_screen_body.dart';
import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CalendarScreenBody(),
    );
  }
}