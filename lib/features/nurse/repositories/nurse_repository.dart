// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/services/firestore_service.dart';
import '../../../models/appointment_model.dart';

class NurseRepository {
  final FirestoreService firestore = FirestoreService();

  /// Expose FirestoreService
  FirestoreService get firestoreService => firestore;

  /// Update Nurse Live Location
  Future<void> updateLocation({
    required String nurseId,
    required double latitude,
    required double longitude,
  }) async {
    try {
      await firestore.locations.doc(nurseId).set({
        "latitude": latitude,
        "longitude": longitude,
        "updatedAt": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      print("✅ Location Updated");
    } catch (e) {
      print("❌ Failed to update location : $e");
    }
  }

  /// Listen to Nurse Location
  Stream<Map<String, dynamic>> getNurseLocation(String nurseId) {
    return firestore.locations.doc(nurseId).snapshots().map((doc) {
      if (!doc.exists) return {};

      return Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
    });
  }

  /// Get Assigned Visits
  Future<List<AppointmentModel>> getAssignedVisits(String nurseId) async {
    try {
      final snapshot = await firestore.appointments
          .where("assignedNurseId", isEqualTo: nurseId)
          .get();

      return snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data() as Map);

        data["id"] = doc.id;

        return AppointmentModel.fromMap(data);
      }).toList();
    } catch (e) {
      print("❌ Failed to fetch visits : $e");
      return [];
    }
  }

  /// Update Visit Status
  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required AppointmentStatus status,
  }) async {
    try {
      await firestore.appointments.doc(appointmentId).update({
        "status": status.name,
        "updatedAt": FieldValue.serverTimestamp(),
      });

      print("✅ Status Updated");
    } catch (e) {
      print("❌ Failed to update status : $e");
    }
  }
}
