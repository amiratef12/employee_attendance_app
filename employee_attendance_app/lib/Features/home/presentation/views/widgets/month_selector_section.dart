
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MonthSelectorSection extends StatelessWidget {
  const MonthSelectorSection({
    super.key,
    required this.month,
    required this.screenWidth,
    required this.onTap,
  });

  final DateTime month;
  final double screenWidth;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      color: Colors.black54,
      fontFamily: 'NexaBold',
      fontSize: screenWidth / 18,
    );

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 32),
          alignment: Alignment.centerLeft,
          child: Text(
            DateFormat('MMMM').format(month),
            style: textStyle,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 32),
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: onTap,
            child: Text(
              'Pick a Month',
              style: textStyle,
            ),
          ),
        ),
      ],
    );
  }
}
