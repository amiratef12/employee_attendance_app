import 'package:employee_attendance_app/Features/home/presentation/views/calendar_screen.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/profile_screen.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/today_screen.dart';
import 'package:flutter/material.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key, required this.currentIndex});
final int currentIndex ;
  @override
  Widget build(BuildContext context) {
    return IndexedStack(
        index: currentIndex,
        children: [
CalendarScreen() ,
TodayScreen() ,
ProfileScreen()
        ],
      );
  }
}