// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../core/services/firestore_service.dart';

class NurseRepository {
  final FirestoreService firestore = Get.find();

  Future<void> updateLocation({
    required String nurseId,
    required double latitude,
    required double longitude,
  }) async {
    print("Updating Firestore...");

    await firestore.locations.doc(nurseId).set({
      "latitude": latitude,
      "longitude": longitude,
      "updatedAt": FieldValue.serverTimestamp(),
    });

    print("Firestore Updated");
  }
}
