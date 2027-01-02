
import 'package:flutter/material.dart';

class AttendanceStatusCard extends StatelessWidget {
  const AttendanceStatusCard({
    super.key,
    required this.checkIn,
    required this.checkOut,
    required this.screenWidth,
  });

  final String checkIn;
  final String checkOut;
  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 32),
          alignment: Alignment.centerLeft,
          child: Text(
            "Today's status",
            style: TextStyle(
              color: Colors.black54,
              fontFamily: 'NexaBold',
              fontSize: screenWidth / 18,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 12, bottom: 32),
          height: 150,
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(2, 2),
              ),
            ],
            borderRadius: BorderRadius.all(
              Radius.circular(20),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Check In',
                        style: TextStyle(
                          fontFamily: 'NexaRegular',
                          fontSize: screenWidth / 20,
                          color: Colors.black54,
                        ),
                      ),
                      Text(
                        checkIn,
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
                    children: [
                      Text(
                        'Check out',
                        style: TextStyle(
                          fontFamily: 'NexaRegular',
                          fontSize: screenWidth / 20,
                          color: Colors.black54,
                        ),
                      ),
                      Text(
                        checkOut,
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
        ),
      ],
    );
  }
}
