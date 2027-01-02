
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> updateProfile({
    required String employeeId,
    required String firstName,
    required String lastName,
    required String birthDate,
    required String address,
  }) async {
    final employeeSnapshot = await _firestore
        .collection('Employee')
        .where('id', isEqualTo: employeeId)
        .limit(1)
        .get();

    if (employeeSnapshot.docs.isEmpty) {
      throw Exception('Employee not found');
    }

    final employeeDocumentId = employeeSnapshot.docs.first.id;

    await _firestore
        .collection('Employee')
        .doc(employeeDocumentId)
        .update({
      'firstName': firstName,
      'lastName': lastName,
      'birthDate': birthDate,
      'address': address,
      'canEdit': false,
    });
  }
}
