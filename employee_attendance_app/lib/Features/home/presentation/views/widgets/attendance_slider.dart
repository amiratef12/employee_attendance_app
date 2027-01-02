
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class AttendanceSlider extends StatelessWidget {
  const AttendanceSlider({
    super.key,
    required this.checkIn,
    required this.checkOut,
    required this.screenWidth,
    required this.slideKey,
    required this.onSubmit,
  });

  final String checkIn;
  final String checkOut;
  final double screenWidth;
  final GlobalKey<SlideActionState> slideKey;
  final Future<void> Function() onSubmit;

  @override
  Widget build(BuildContext context) {
    if (checkOut != '--/--') {
      return Container(
        margin: const EdgeInsets.only(
          top: 32,
          bottom: 32,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'You have completed this day!',
            maxLines: 1,
            style: TextStyle(
              fontFamily: 'NexaRegular',
              fontSize: screenWidth / 20,
              color: Colors.black54,
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(
        top: 24,
        bottom: 12,
      ),
      child: SlideAction(
        sliderButtonIconPadding: 20,
        key: slideKey,
        text: checkIn == '--/--'
            ? 'Slide to Check In'
            : 'Slide to Check Out',
        textStyle: TextStyle(
          color: Colors.black54,
          fontSize: screenWidth / 20,
          fontFamily: 'NexaRegular',
        ),
        outerColor: Colors.white,
        innerColor: kPrimaryColor,
        onSubmit: onSubmit,
      ),
    );
  }
}

