
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:employee_attendance_app/constants.dart';

class DateTimeSection extends StatelessWidget {
  const DateTimeSection({
    super.key,
    required this.screenWidth,
  });

  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Current Date
        Container(
          alignment: Alignment.centerLeft,
          child: RichText(
            text: TextSpan(
              text: DateTime.now().day.toString(),
              style: TextStyle(
                color: kPrimaryColor,
                fontSize: screenWidth / 18,
                fontFamily: 'NexaBold',
              ),
              children: [
                TextSpan(
                  text: DateFormat(' MMMM yyyy')
                      .format(DateTime.now()),
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth / 20,
                    fontFamily: 'NexaBold',
                  ),
                ),
              ],
            ),
          ),
        ),

        // Live Clock
        StreamBuilder<int>(
          stream: Stream.periodic(
            const Duration(seconds: 1),
            (count) => count,
          ),
          builder: (context, _) {
            return Container(
              alignment: Alignment.centerLeft,
              child: Text(
                DateFormat('hh:mm:ss a').format(DateTime.now()),
                style: TextStyle(
                  fontFamily: 'NexaRegular',
                  fontSize: screenWidth / 20,
                  color: Colors.black54,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}