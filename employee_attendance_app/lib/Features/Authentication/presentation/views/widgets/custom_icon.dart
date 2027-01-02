
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Container(
      height: screenHeight / 2.5,
      width: screenWidth,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(70),
        ),
        color: kPrimaryColor,
      ),
      child: Center(
        child: Icon(
          Icons.person,
          color: Colors.white,
          size: screenWidth / 5,
        ),
      ),
    );
  }
}
