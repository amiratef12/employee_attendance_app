
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/calendar_header_section.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/month_selector_section.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/attendance_records_section.dart';
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:month_year_picker/month_year_picker.dart';

class CalendarScreenBody extends StatefulWidget {
  const CalendarScreenBody({super.key});

  @override
  State<CalendarScreenBody> createState() => _CalendarScreenBodyState();
}

class _CalendarScreenBodyState extends State<CalendarScreenBody> {
  DateTime _month = DateTime.now();

  Stream<QuerySnapshot<Map<String, dynamic>>> get _attendanceStream {
    return FirebaseFirestore.instance
        .collection('Employee')
        .doc(User.id)
        .collection('Record')
        .snapshots();
  }

  Future<void> _pickMonth() async {
    final month = await showMonthYearPicker(
      context: context,
      initialDate: _month,
      firstDate: DateTime(2026),
      lastDate: DateTime(2099),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: kPrimaryColor,
              secondary: kPrimaryColor,
              onSecondary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (!mounted) return;

    if (month != null) {
      setState(() {
        _month = month;
      });
    }
  }

  bool _isSelectedMonth(DateTime date) {
    return date.year == _month.year && date.month == _month.month;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CalendarHeaderSection(screenWidth: screenWidth),

            MonthSelectorSection(
              month: _month,
              screenWidth: screenWidth,
              onTap: _pickMonth,
            ),

            if (User.id != '')
              AttendanceRecordsSection(
                attendanceStream: _attendanceStream,
                month: _month,
                screenWidth: screenWidth,
                screenHeight: screenHeight,
                isSelectedMonth: _isSelectedMonth,
              ),
          ],
        ),
      ),
    );
  }
}
