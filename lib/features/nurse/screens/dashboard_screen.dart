// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../models/appointment_model.dart';
import '../../../routes/app_routes.dart';
import '../controllers/nurse_controller.dart';

class NurseDashboard extends GetView<NurseController> {
  const NurseDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadAssignedVisits();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Nurse Dashboard"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Get.offAllNamed(AppRoutes.login);
            },
          ),
        ],
      ),

      body: Obx(() {
        /// -------------------------------
        /// VISIT COMPLETED SCREEN
        /// -------------------------------

        if (controller.visitCompleted.value) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 15,
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.green.shade100,
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 60,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Visit Completed",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Patient visit completed successfully.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, height: 1.4),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          controller.visitCompleted.value = false;
                        },
                        child: const Text("Done"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// -------------------------------
              /// NURSE INFO CARD
              /// -------------------------------
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.green.shade100,
                          child: const Icon(
                            Icons.local_hospital,
                            color: Colors.green,
                            size: 30,
                          ),
                        ),

                        const SizedBox(width: 15),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Siya Patel",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text("Home Visit Nurse"),
                            ],
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: controller.isTracking.value
                                ? Colors.green.shade100
                                : Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(30),
                          ),

                          child: Text(
                            controller.isTracking.value ? "Tracking" : "Idle",
                            style: TextStyle(
                              color: controller.isTracking.value
                                  ? Colors.green
                                  : Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.red),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            "${controller.currentPosition.value.latitude.toStringAsFixed(5)}, "
                            "${controller.currentPosition.value.longitude.toStringAsFixed(5)}",
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// ===========================================
              /// ASSIGNED VISITS
              /// ===========================================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.assignment, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "Assigned Visits",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    if (controller.assignedVisits.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        child: const Center(
                          child: Text(
                            "No visits assigned",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),

                    ...controller.assignedVisits.map((visit) {
                      final selected =
                          controller.selectedVisit.value?.id == visit.id;

                      return GestureDetector(
                        onTap: () {
                          controller.selectVisit(visit);
                        },

                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),

                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.blue.shade50
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(16),

                            border: Border.all(
                              color: selected
                                  ? Colors.blue
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: Colors.green.shade100,
                                    child: const Icon(
                                      Icons.person,
                                      color: Colors.green,
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          visit.patientName,
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          visit.reason,
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Chip(
                                    backgroundColor:
                                        visit.status ==
                                            AppointmentStatus.completed
                                        ? Colors.green.shade100
                                        : Colors.orange.shade100,

                                    label: Text(
                                      visit.status.name,
                                      style: TextStyle(
                                        color:
                                            visit.status ==
                                                AppointmentStatus.completed
                                            ? Colors.green
                                            : Colors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    size: 18,
                                    color: Colors.red,
                                  ),

                                  const SizedBox(width: 5),

                                  Expanded(
                                    child: Text(
                                      visit.address,
                                      style: const TextStyle(
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  const Icon(Icons.access_time, size: 18),

                                  const SizedBox(width: 5),

                                  Text(visit.appointmentTime),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// ===========================================
              /// SELECTED PATIENT
              /// ===========================================
              if (controller.selectedVisit.value != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Patient Details",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "Patient : ${controller.selectedVisit.value!.patientName}",
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Doctor : ${controller.selectedVisit.value!.doctorName}",
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Reason : ${controller.selectedVisit.value!.reason}",
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Address : ${controller.selectedVisit.value!.address}",
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Time : ${controller.selectedVisit.value!.appointmentTime}",
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 20),

              /// ===========================================
              /// LIVE LOCATION MAP
              /// ===========================================
              const Row(
                children: [
                  Icon(Icons.map, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    "Live Nurse Location",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 320,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Obx(
                    () => GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: controller.currentPosition.value,
                        zoom: 16,
                      ),

                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                      zoomControlsEnabled: false,
                      compassEnabled: true,

                      onMapCreated: (GoogleMapController mapController) {
                        controller.mapController = mapController;
                      },

                      markers: {
                        Marker(
                          markerId: const MarkerId("nurse"),
                          position: controller.currentPosition.value,
                          infoWindow: const InfoWindow(
                            title: "Current Nurse Location",
                          ),
                        ),

                        if (controller.selectedVisit.value != null)
                          Marker(
                            markerId: const MarkerId("patient"),
                            position: controller.currentPosition.value,
                            icon: BitmapDescriptor.defaultMarkerWithHue(
                              BitmapDescriptor.hueBlue,
                            ),
                            infoWindow: InfoWindow(
                              title:
                                  controller.selectedVisit.value!.patientName,
                              snippet: controller.selectedVisit.value!.address,
                            ),
                          ),
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// ===========================================
              /// APPOINTMENT STATUS
              /// ===========================================
              if (controller.currentStatus.value != AppointmentStatus.completed)
                if (controller.selectedVisit.value != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Update Visit Status",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 18),

                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                controller.updateVisitStatus(
                                  AppointmentStatus.waiting,
                                );
                              },
                              icon: const Icon(Icons.schedule),
                              label: const Text("Waiting"),
                            ),

                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                controller.updateVisitStatus(
                                  AppointmentStatus.arrived,
                                );
                              },
                              icon: const Icon(Icons.location_on),
                              label: const Text("Arrived"),
                            ),

                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                controller.updateVisitStatus(
                                  AppointmentStatus.inProgress,
                                );
                              },
                              icon: const Icon(Icons.play_arrow),
                              label: const Text("In Progress"),
                            ),

                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                controller.updateVisitStatus(
                                  AppointmentStatus.completed,
                                );
                              },
                              icon: const Icon(Icons.check_circle),
                              label: const Text("Completed"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

              const SizedBox(height: 20),

              /// ===========================================
              /// START / STOP TRACKING
              /// ===========================================
              if (controller.currentStatus.value != AppointmentStatus.completed)
                const SizedBox(height: 20),
              if (controller.currentStatus.value != AppointmentStatus.completed)
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: controller.isTracking.value
                          ? Colors.red
                          : Colors.green,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: controller.isTracking.value
                        ? controller.stopTracking
                        : () async {
                            if (controller.selectedVisit.value == null) {
                              Get.snackbar(
                                "Select Visit",
                                "Please select a patient visit first.",
                                snackPosition: SnackPosition.BOTTOM,
                              );
                              return;
                            }

                            await controller.startTracking();
                          },
                    icon: Icon(
                      controller.isTracking.value
                          ? Icons.stop_circle
                          : Icons.play_arrow,
                    ),
                    label: Text(
                      controller.isTracking.value ? "End Visit" : "Start Visit",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),
    );
  }
}
