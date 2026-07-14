import 'dart:async';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hive/hive.dart';

import '../../../core/services/location_service.dart';
import '../../../models/appointment_model.dart';
import '../repositories/nurse_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NurseController extends GetxController {
  final LocationService locationService = Get.find();

  final NurseRepository repository = NurseRepository();

  final currentPosition = const LatLng(19.0760, 72.8777).obs;

  final isTracking = false.obs;

  final visitCompleted = false.obs;

  final assignedVisits = <AppointmentModel>[].obs;

  final selectedVisit = Rxn<AppointmentModel>();

  final currentStatus = AppointmentStatus.waiting.obs;

  GoogleMapController? mapController;

  StreamSubscription<Position>? locationSubscription;

  StreamSubscription<DocumentSnapshot>? firestoreLocationSubscription;

  late Box appBox;

  @override
  void onInit() {
    super.onInit();

    Future.microtask(() async {
      appBox = await Hive.openBox("app_data");

      await restoreLastLocation();

      await loadAssignedVisits();

      await restoreTrackingState();

      await checkBackgroundUploads();

      listenToMyLocation();
    });
  }

  Future<void> restoreTrackingState() async {
    final service = FlutterBackgroundService();

    final running = await service.isRunning();

    isTracking.value = running;

    await appBox.put("isTracking", running);

    final selectedVisitId = appBox.get("selectedVisitId");

    if (selectedVisitId != null) {
      try {
        final visit = assignedVisits.firstWhere((e) => e.id == selectedVisitId);

        selectedVisit.value = visit;
        currentStatus.value = visit.status;
      } catch (_) {}
    }
  }

  Future<void> loadAssignedVisits() async {
    assignedVisits.value = await repository.getAssignedVisits("nurse_001");
  }

  void selectVisit(AppointmentModel visit) {
    selectedVisit.value = visit;
    currentStatus.value = visit.status;

    appBox.put("selectedVisitId", visit.id);
  }

  Future<void> startTracking() async {
    final hasPermission = await locationService.requestPermission();

    if (!hasPermission) {
      Get.snackbar("Permission", "Location permission denied");
      return;
    }

    if (isTracking.value) return;

    isTracking.value = true;

    await appBox.put("isTracking", true);

    if (selectedVisit.value != null) {
      await appBox.put("selectedVisitId", selectedVisit.value!.id);
    }

    final service = FlutterBackgroundService();

    await service.startService();

    locationSubscription = locationService.getLocationStream().listen((
      position,
    ) async {
      currentPosition.value = LatLng(position.latitude, position.longitude);

      final box = await Hive.openBox("app_data");

      await box.put("lastLatitude", position.latitude);
      await box.put("lastLongitude", position.longitude);

      mapController?.animateCamera(
        CameraUpdate.newLatLng(currentPosition.value),
      );

      await repository.updateLocation(
        nurseId: "nurse_001",
        latitude: position.latitude,
        longitude: position.longitude,
      );
    });
  }

  Future<void> stopTracking() async {
    await locationSubscription?.cancel();

    final service = FlutterBackgroundService();

    service.invoke("stopService");

    isTracking.value = false;

    visitCompleted.value = true;

    await appBox.put("isTracking", false);

    await appBox.delete("selectedVisitId");

    Get.snackbar("Success", "Visit Completed");
  }

  Future<void> updateVisitStatus(AppointmentStatus status) async {
    if (selectedVisit.value == null) return;

    await repository.updateAppointmentStatus(
      appointmentId: selectedVisit.value!.id,
      status: status,
    );

    currentStatus.value = status;

    selectedVisit.value = selectedVisit.value!.copyWith(status: status);

    final index = assignedVisits.indexWhere(
      (e) => e.id == selectedVisit.value!.id,
    );

    if (index != -1) {
      assignedVisits[index] = selectedVisit.value!;
    }

    if (status == AppointmentStatus.completed) {
      await stopTracking();
    }
  }

  String get statusText {
    switch (currentStatus.value) {
      case AppointmentStatus.waiting:
        return "Waiting";

      case AppointmentStatus.arrived:
        return "Arrived";

      case AppointmentStatus.inProgress:
        return "In Progress";

      case AppointmentStatus.completed:
        return "Completed";
    }
  }

  Future<void> checkBackgroundUploads() async {
    final count = appBox.get("backgroundUploadCount", defaultValue: 0);

    if (count > 0) {
      Get.snackbar(
        "Background Tracking",
        "$count location updates were sent while the app was in background.",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );

      await appBox.put("backgroundUploadCount", 0);
    }
  }

  Future<void> restoreLastLocation() async {
    final box = await Hive.openBox("app_data");

    final lat = box.get("lastLatitude");
    final lng = box.get("lastLongitude");

    if (lat != null && lng != null) {
      currentPosition.value = LatLng(lat, lng);
    }
  }

  void listenToMyLocation() {
    firestoreLocationSubscription?.cancel();

    firestoreLocationSubscription = repository.firestore.locations
        .doc("nurse_001")
        .snapshots()
        .listen((DocumentSnapshot doc) async {
          if (!doc.exists) return;

          final data = doc.data() as Map<String, dynamic>;

          final latitude = (data["latitude"] as num).toDouble();
          final longitude = (data["longitude"] as num).toDouble();

          currentPosition.value = LatLng(latitude, longitude);

          if (mapController != null) {
            try {
              await mapController!.animateCamera(
                CameraUpdate.newLatLng(currentPosition.value),
              );
            } catch (_) {}
          }
        });
  }

  @override
  void onClose() {
    locationSubscription?.cancel();

    firestoreLocationSubscription?.cancel();

    mapController?.dispose();

    super.onClose();
  }
}
