
import 'package:flutter/material.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({
    super.key,
    required this.employeeId,
    required this.screenWidth,
  });

  final String employeeId;
  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 32),
          alignment: Alignment.centerLeft,
          child: Text(
            'Welcome',
            style: TextStyle(
              color: Colors.black54,
              fontFamily: 'NexaRegular',
              fontSize: screenWidth / 20,
            ),
          ),
        ),
        Container(
          alignment: Alignment.centerLeft,
          child: Text(
            'Employee $employeeId',
            style: TextStyle(
              fontFamily: 'NexaBold',
              fontSize: screenWidth / 18,
            ),
          ),
        ),
      ],
    );
  }
}
