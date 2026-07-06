import 'package:get/get.dart';
import 'package:wecare/models/nurse_model.dart';

import '../../../core/services/firestore_service.dart';
import '../../../models/appointment_model.dart';

class DoctorRepository {
  final FirestoreService firestoreService = Get.find<FirestoreService>();

  Stream<List<AppointmentModel>> getAppointments() {
    return firestoreService.appointments.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;

        return AppointmentModel.fromMap(data);
      }).toList();
    });
  }

  Future<void> updateAppointmentStatus(
    String appointmentId,
    AppointmentStatus status,
  ) async {
    await firestoreService.appointments.doc(appointmentId).update({
      'status': status.name,
    });
  }

  Future<void> assignNurse({
    required String appointmentId,
    required NurseModel nurse,
  }) async {
    await firestoreService.appointments.doc(appointmentId).update({
      "assignedNurseId": nurse.id,
      "assignedNurseName": nurse.name,
    });
  }
}
