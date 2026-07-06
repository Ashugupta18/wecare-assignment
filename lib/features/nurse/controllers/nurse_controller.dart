import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wecare/features/nurse/repositories/nurse_repository.dart';

import '../../../core/services/location_service.dart';

class NurseController extends GetxController {
  final LocationService locationService = Get.find();

  final currentPosition = const LatLng(19.0760, 72.8777).obs;
  final isTracking = false.obs;

  GoogleMapController? mapController;
  StreamSubscription<Position>? locationSubscription;

  final NurseRepository repository = NurseRepository();

  final visitCompleted = false.obs;

  void startTracking() async {
    print("========== START TRACKING ==========");

    final hasPermission = await locationService.requestPermission();

    if (!hasPermission) {
      Get.snackbar("Permission", "Location permission denied");
      return;
    }

    if (isTracking.value) return;

    isTracking.value = true;

    locationSubscription = locationService.getLocationStream().listen((
      position,
    ) async {
      print("📍 ${position.latitude}, ${position.longitude}");

      currentPosition.value = LatLng(position.latitude, position.longitude);

      mapController?.animateCamera(
        CameraUpdate.newLatLng(currentPosition.value),
      );

      await repository.updateLocation(
        nurseId: "nurse_001",
        latitude: position.latitude,
        longitude: position.longitude,
      );

      print("✅ Uploaded to Firestore");
    });
  }

  void stopTracking() {
    locationSubscription?.cancel();

    isTracking.value = false;

    visitCompleted.value = true;

    Get.snackbar("Success", "Visit Completed");
  }

  @override
  void onClose() {
    locationSubscription?.cancel();
    super.onClose();
  }
}
