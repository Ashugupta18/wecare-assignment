import 'dart:async';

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

  /// Firestore subscription
  StreamSubscription<DocumentSnapshot>? locationSubscription;

  /// Last updated text
  final lastUpdated = "".obs;

  DateTime? lastUpdateTime;

  Timer? timer;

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
    // Cancel previous subscription
    locationSubscription?.cancel();

    locationSubscription = repository.getNurseLocation(nurseId).listen((
      DocumentSnapshot doc,
    ) async {
      if (!doc.exists) return;

      final data = doc.data() as Map<String, dynamic>;

      print("========= PATIENT LOCATION =========");
      print(data);

      final latitude = (data["latitude"] as num).toDouble();
      final longitude = (data["longitude"] as num).toDouble();

      print("Latitude : $latitude");
      print("Longitude: $longitude");

      nursePosition.value = LatLng(latitude, longitude);

      // Move map camera safely
      if (mapController != null) {
        try {
          await mapController!.animateCamera(
            CameraUpdate.newLatLng(LatLng(latitude, longitude)),
          );
        } catch (e) {
          print("Map animation error: $e");
        }
      }

      // Update "Last updated"
      final timestamp = data["updatedAt"];

      if (timestamp != null && timestamp is Timestamp) {
        lastUpdateTime = timestamp.toDate();

        updateLastUpdated();

        timer?.cancel();

        timer = Timer.periodic(
          const Duration(seconds: 1),
          (_) => updateLastUpdated(),
        );
      }
    });
  }

  void updateLastUpdated() {
    if (lastUpdateTime == null) return;

    final diff = DateTime.now().difference(lastUpdateTime!);

    if (diff.inSeconds < 60) {
      lastUpdated.value = "${diff.inSeconds} sec ago";
    } else if (diff.inMinutes < 60) {
      lastUpdated.value = "${diff.inMinutes} min ago";
    } else {
      lastUpdated.value = "${diff.inHours} hr ago";
    }
  }

  @override
  void onClose() {
    timer?.cancel();

    locationSubscription?.cancel();

    mapController?.dispose();

    super.onClose();
  }
}
