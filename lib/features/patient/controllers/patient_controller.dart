import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../models/appointment_model.dart';
import '../repositories/patient_repository.dart';

class PatientController extends GetxController {
  final PatientRepository repository = PatientRepository();

  final appointments = <AppointmentModel>[].obs;

  final nursePosition = const LatLng(19.0760, 72.8777).obs;

  GoogleMapController? mapController;

  Stream<DocumentSnapshot>? _locationStream;

  @override
  void onInit() {
    super.onInit();

    repository.getAppointments("patient_001").listen((event) {
      appointments.assignAll(event);

      if (appointments.isNotEmpty) {
        final appointment = appointments.first;

        if (appointment.assignedNurseId.isNotEmpty) {
          listenToNurseLocation(appointment.assignedNurseId);
        }
      }
    });
  }

  void listenToNurseLocation(String nurseId) {
    _locationStream = repository.getNurseLocation(nurseId);

    _locationStream!.listen((DocumentSnapshot doc) {
      if (!doc.exists) return;

      final data = doc.data() as Map<String, dynamic>;

      final latitude = (data["latitude"] as num).toDouble();
      final longitude = (data["longitude"] as num).toDouble();

      nursePosition.value = LatLng(latitude, longitude);

      mapController?.animateCamera(CameraUpdate.newLatLng(nursePosition.value));
    });
  }
}
