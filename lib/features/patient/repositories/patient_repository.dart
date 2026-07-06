import 'package:get/get.dart';

import '../../../core/services/firestore_service.dart';
import '../../../models/appointment_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientRepository {
  final FirestoreService firestoreService = Get.find();

  Stream<List<AppointmentModel>> getAppointments(String patientId) {
    return firestoreService.appointments
        .where("patientId", isEqualTo: patientId)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map(
                (doc) => AppointmentModel.fromMap(
                  doc.data() as Map<String, dynamic>,
                ),
              )
              .toList();
        });
  }

  Stream<DocumentSnapshot> getNurseLocation(String nurseId) {
    return firestoreService.locations.doc(nurseId).snapshots();
  }
}
