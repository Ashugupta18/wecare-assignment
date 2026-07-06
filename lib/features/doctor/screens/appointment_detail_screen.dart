// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wecare/core/widgets/status_chip.dart';
import 'package:wecare/features/doctor/controllers/appointment_detail_controller.dart';
import 'package:wecare/features/doctor/widgets/assign_nurse_bottom_sheet.dart';
import 'package:wecare/models/appointment_model.dart';

class AppointmentDetailScreen extends GetView<AppointmentDetailController> {
  const AppointmentDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appointment = controller.appointment;

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Appointment Details"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        appointment.patientName[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      appointment.patientName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    StatusChip(status: appointment.status.name),

                    const Divider(height: 35),

                    detailRow(
                      Icons.medical_services,
                      Colors.red,
                      "Reason",
                      appointment.reason,
                    ),

                    const SizedBox(height: 18),

                    detailRow(
                      Icons.schedule,
                      Colors.blue,
                      "Appointment Time",
                      appointment.appointmentTime,
                    ),

                    if (appointment.assignedNurseName.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      detailRow(
                        Icons.local_hospital,
                        Colors.green,
                        "Assigned Nurse",
                        appointment.assignedNurseName,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Update Status",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Obx(
                      () => RadioListTile<AppointmentStatus>(
                        value: AppointmentStatus.waiting,
                        groupValue: controller.selectedStatus.value,
                        title: const Text("Waiting"),
                        onChanged: (value) {
                          controller.selectedStatus.value = value!;
                        },
                      ),
                    ),

                    Obx(
                      () => RadioListTile<AppointmentStatus>(
                        value: AppointmentStatus.inProgress,
                        groupValue: controller.selectedStatus.value,
                        title: const Text("In Progress"),
                        onChanged: (value) {
                          controller.selectedStatus.value = value!;
                        },
                      ),
                    ),

                    Obx(
                      () => RadioListTile<AppointmentStatus>(
                        value: AppointmentStatus.completed,
                        groupValue: controller.selectedStatus.value,
                        title: const Text("Completed"),
                        onChanged: (value) {
                          controller.selectedStatus.value = value!;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.person_add_alt_1),
                label: const Text("Assign Nurse"),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) =>
                        AssignNurseBottomSheet(appointment: appointment),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text(
                  "Save Changes",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: controller.saveChanges,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(IconData icon, Color color, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 4),

              Text(value, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}
