
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AttendanceRecordCard extends StatelessWidget {
  const AttendanceRecordCard({
    super.key,
    required this.date,
    required this.checkIn,
    required this.checkOut,
    required this.screenWidth,
    required this.index,
  });

  final DateTime date;
  final String checkIn;
  final String checkOut;
  final double screenWidth;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: index > 0 ? 12 : 6,
        left: 6,
        right: 6,
      ),
      height: 150,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(2, 2),
          ),
        ],
        borderRadius: const BorderRadius.all(Radius.circular(20)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: kPrimaryColor,
              ),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    DateFormat('EE\ndd').format(date),
                    style: TextStyle(
                      fontFamily: 'NexaBold',
                      fontSize: screenWidth / 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Check In',
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'NexaRegular',
                      fontSize: screenWidth / 20,
                      color: Colors.black54,
                    ),
                  ),
                 Text(
                   checkIn,
                   maxLines: 1,
                   style: TextStyle(
                     fontFamily: 'NexaBold',
                     fontSize: screenWidth / 18,
                   ),
                 ),
                ],
              ),
            ),
          ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Check out',
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'NexaRegular',
                      fontSize: screenWidth / 20,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    checkOut,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'NexaBold',
                      fontSize: screenWidth / 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
