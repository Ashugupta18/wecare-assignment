import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wecare/features/patient/screens/appointment_completed_screen.dart';
import 'package:wecare/models/appointment_model.dart';
import 'package:wecare/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/status_chip.dart';
import '../controllers/patient_controller.dart';

class PatientDashboard extends GetView<PatientController> {
  const PatientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Patient Dashboard"),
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
        if (controller.appointments.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        final appointment = controller.appointments.first;
        if (appointment.status == AppointmentStatus.completed) {
          return const AppointmentCompletedScreen();
        }
        if (appointment.assignedNurseId.isEmpty) {
          return Center(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(24),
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
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.hourglass_empty, size: 70, color: Colors.orange),
                  SizedBox(height: 20),
                  Text(
                    "Waiting for Doctor to assign a Nurse",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.blue.shade50,
                          child: const Icon(
                            Icons.person,
                            color: Colors.blue,
                            size: 30,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                appointment.patientName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                appointment.reason,
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),

                        StatusChip(status: appointment.status.name),
                      ],
                    ),

                    const SizedBox(height: 20),

                    const Divider(),

                    ListTile(
                      leading: const Icon(
                        Icons.medical_services,
                        color: Colors.blue,
                      ),
                      title: const Text("Doctor"),
                      subtitle: Text(appointment.doctorName),
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.local_hospital,
                        color: Colors.green,
                      ),
                      title: const Text("Assigned Nurse"),
                      subtitle: Text(appointment.assignedNurseName),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              const Row(
                children: [
                  Icon(Icons.location_on, color: Colors.red),
                  SizedBox(width: 8),
                  Text(
                    "Live Nurse Location",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Obx(
                  () => Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.blue),
                      const SizedBox(width: 8),
                      Text(
                        controller.lastUpdated.isEmpty
                            ? "Waiting for nurse location..."
                            : "Last updated: ${controller.lastUpdated.value}",
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: Obx(
                  () => ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: controller.nursePosition.value,
                        zoom: 16,
                      ),
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                      markers: {
                        Marker(
                          markerId: const MarkerId("nurse"),
                          position: controller.nursePosition.value,
                          infoWindow: const InfoWindow(title: "Assigned Nurse"),
                        ),
                      },
                      onMapCreated: (mapController) {
                        controller.mapController = mapController;

                        mapController.animateCamera(
                          CameraUpdate.newLatLng(
                            controller.nursePosition.value,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
