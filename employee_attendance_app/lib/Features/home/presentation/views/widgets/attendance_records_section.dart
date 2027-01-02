
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/attendance_record_card.dart';
import 'package:flutter/material.dart';

class AttendanceRecordsSection extends StatelessWidget {
  const AttendanceRecordsSection({
    super.key,
    required this.attendanceStream,
    required this.month,
    required this.screenWidth,
    required this.screenHeight,
    required this.isSelectedMonth,
  });

  final Stream<QuerySnapshot<Map<String, dynamic>>> attendanceStream;
  final DateTime month;
  final double screenWidth;
  final double screenHeight;
  final bool Function(DateTime) isSelectedMonth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight / 1.45,
      child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: attendanceStream,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final records = snapshot.data!.docs;

            return ListView.builder(
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                final date = (record['date'] as Timestamp).toDate();

                if (!isSelectedMonth(date)) {
                  return const SizedBox();
                }

                return AttendanceRecordCard(
                  date: date,
                  checkIn: record['checkIn'],
                  checkOut: record['checkOut'],
                  screenWidth: screenWidth,
                  index: index,
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
