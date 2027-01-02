
import 'package:flutter/material.dart';

class CalendarHeaderSection extends StatelessWidget {
  const CalendarHeaderSection({
    super.key,
    required this.screenWidth,
  });

  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 32),
      alignment: Alignment.centerLeft,
      child: Text(
        'My Attendance',
        style: TextStyle(
          color: Colors.black54,
          fontFamily: 'NexaBold',
          fontSize: screenWidth / 18,
        ),
      ),
    );
  }
}
