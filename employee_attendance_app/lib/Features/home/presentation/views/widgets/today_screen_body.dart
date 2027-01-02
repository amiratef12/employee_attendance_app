
import 'dart:async';
import 'package:employee_attendance_app/Features/home/data/repositories/attendance_repository.dart';
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:employee_attendance_app/core/utils/functions/internet_connection.dart';
import 'package:employee_attendance_app/core/utils/functions/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:employee_attendance_app/Features/home/data/services/location_service.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/welcome_section.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/attendance_status_card.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/date_time_section.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/attendance_slider.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/location_info.dart';
class TodayScreenBody extends StatefulWidget {
  const TodayScreenBody({super.key});

  @override
  State<TodayScreenBody> createState() => _TodayScreenBodyState();
}

class _TodayScreenBodyState extends State<TodayScreenBody> {
  String checkIn = '--/--';
  String checkOut = '--/--';
  String location = '';

  final GlobalKey<SlideActionState> key = GlobalKey();
  final AttendanceRepository _attendanceRepository =
    AttendanceRepository();

  @override
  void initState() {
    super.initState();
    _getRecord();
  }

  Future<void> _getRecord() async {
  try {
    final data = await _attendanceRepository.getTodayRecord(
      User.employeeId,
    );

    if (!mounted) return;

    setState(() {
      checkIn = data?['checkIn'] ?? '--/--';
      checkOut = data?['checkOut'] ?? '--/--';
    });
  } catch (e) {
    debugPrint('Get Record Error: $e');

    if (!mounted) return;

    setState(() {
      checkIn = '--/--';
      checkOut = '--/--';
    });
  }
}

  

Future<bool> getLocation() async {
  final address = await LocationService.getAddress();

  if (!mounted) return false;

  if (address == 'RATE_LIMIT_EXCEEDED') {
    showSnackBar(
      'تم تجاوز عدد الطلبات المسموح، حاول مرة أخرى.',
      context,
    );
    return false;
  }

  if (address == null || address.isEmpty) {
    showSnackBar(
      'تعذر تحديد عنوانك، فعل خدمة الموقع و حاول مرة أخرى.',
      context,
    );
    return false;
  }

  setState(() {
    location = address;
  });

  return true;
}


  Future<void> _submitAttendance() async {
  try {
    // Check internet before starting attendance
    final hasInternet = await checkInternetConnection();

    if (!hasInternet) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No internet connection!'),
        ),
      );
      return;
    }

    if (User.lat == 0) {
      await Future.delayed(const Duration(seconds: 3));
    }

    final locationSuccess = await getLocation();

    if (!locationSuccess) return;

    final currentTime =
        DateFormat('hh:mm').format(DateTime.now());

    final isCheckOut =
        await _attendanceRepository.submitAttendance(
      employeeId: User.employeeId,
      currentTime: currentTime,
      location: location,
    );

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() {
        if (isCheckOut) {
          checkOut = currentTime;
        } else {
          checkIn = currentTime;
        }
      });
    });
  } catch (e) {
    debugPrint('SlideAction Error: $e');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Unable to register attendance. Please try again.',
        ),
      ),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Welcome
           WelcomeSection(
  employeeId: User.employeeId,
  screenWidth: screenWidth,
),
            // Today's Status
            AttendanceStatusCard(
  checkIn: checkIn,
  checkOut: checkOut,
  screenWidth: screenWidth,
),

            // Current Date
            DateTimeSection(
  screenWidth: screenWidth,
),

            AttendanceSlider(
  checkIn: checkIn,
  checkOut: checkOut,
  screenWidth: screenWidth,
  slideKey: key,
  onSubmit: _submitAttendance,
),
            LocationInfo(location: location),
          ],
        ),
      ),
    );
  }
}
