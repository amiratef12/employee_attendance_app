
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';

class ProfileSaveButton extends StatelessWidget {
  const ProfileSaveButton({
    super.key,
    required this.screenWidth,
    required this.onPressed,
  });

  final double screenWidth;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: kToolbarHeight,
        width: screenWidth,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: kPrimaryColor,
        ),
        child: const Center(
          child: Text(
            'SAVE',
            style: TextStyle(
              fontFamily: 'NexaBold',
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
