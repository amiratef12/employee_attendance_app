
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get employee document ID
  Future<String?> getEmployeeDocumentId(String employeeId) async {
    final snapshot = await _firestore
        .collection('Employee')
        .where('id', isEqualTo: employeeId)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      return null;
    }

    return snapshot.docs.first.id;
  }

  // Get employee data
  Future<Map<String, dynamic>?> getEmployeeData(
    String documentId,
  ) async {
    final doc = await _firestore
        .collection('Employee')
        .doc(documentId)
        .get();

    return doc.data();
  }
}
