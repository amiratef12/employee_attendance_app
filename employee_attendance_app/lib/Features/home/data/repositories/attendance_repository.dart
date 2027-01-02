
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class AttendanceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get employee document ID
  Future<String> _getEmployeeDocumentId(String employeeId) async {
    final snap = await _firestore
        .collection('Employee')
        .where('id', isEqualTo: employeeId)
        .get();

    if (snap.docs.isEmpty) {
      throw Exception('Employee not found');
    }

    return snap.docs.first.id;
  }

  // Get today's attendance record
  Future<Map<String, dynamic>?> getTodayRecord(
    String employeeId,
  ) async {
    final employeeDocId =
        await _getEmployeeDocumentId(employeeId);

    final today =
        DateFormat('dd MMMM yyyy').format(DateTime.now());

    final record = await _firestore
        .collection('Employee')
        .doc(employeeDocId)
        .collection('Record')
        .doc(today)
        .get();

    return record.data();
  }

  // Register check-in or check-out
  Future<bool> submitAttendance({
    required String employeeId,
    required String currentTime,
    required String location,
  }) async {
    final employeeDocId =
        await _getEmployeeDocumentId(employeeId);

    final today =
        DateFormat('dd MMMM yyyy').format(DateTime.now());

    final record = _firestore
        .collection('Employee')
        .doc(employeeDocId)
        .collection('Record')
        .doc(today);

    final snap = await record.get();

    if (snap.exists) {
      // Check Out
      final oldCheckIn = snap.data()?['checkIn'] ?? '--/--';

      await record.update({
        'date': Timestamp.now(),
        'checkIn': oldCheckIn,
        'checkOut': currentTime,
        'checkOutLocation': location,
      });

      return true;
    } else {
      // Check In
      await record.set({
        'date': Timestamp.now(),
        'checkIn': currentTime,
        'checkOut': '--/--',
        'checkInLocation': location,
      });

      return false;
    }
  }
}
