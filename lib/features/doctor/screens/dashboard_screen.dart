import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/appointment_card.dart';
import '../../../core/widgets/dashboard_header.dart';
import '../../../core/widgets/filter_chip_bar.dart';
import '../../../core/widgets/search_textfield.dart';
import '../../../core/widgets/summary_card.dart';
import '../../../models/appointment_model.dart';
import '../../../routes/app_routes.dart';
import '../controllers/doctor_controller.dart';

class DoctorDashboard extends GetView<DoctorController> {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Doctor Dashboard"),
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const DashboardHeader(
                name: "Dr Rahul Sharma",
                role: "Cardiologist",
              ),

              const SizedBox(height: 15),

              /// Summary Cards
              Obx(
                () => Row(
                  children: [
                    SummaryCard(
                      title: "Appointments",
                      value: controller.appointments.length.toString(),
                      icon: Icons.calendar_month,
                    ),

                    const SizedBox(width: 12),

                    SummaryCard(
                      title: "Pending",
                      value: controller.appointments
                          .where((e) => e.status == AppointmentStatus.waiting)
                          .length
                          .toString(),
                      icon: Icons.pending_actions,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              SearchTextField(
                onChanged: (value) {
                  controller.searchText.value = value;
                },
              ),

              const SizedBox(height: 15),

              Obx(
                () => FilterChipBar(
                  selected: controller.selectedStatus.value,
                  onSelected: (status) {
                    controller.selectedStatus.value = status;
                  },
                ),
              ),

              const SizedBox(height: 15),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Today's Appointments",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: Obx(() {
                  if (controller.filteredAppointments.isEmpty) {
                    return const Center(
                      child: Text(
                        "No appointments found",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.filteredAppointments.length,
                    itemBuilder: (_, index) {
                      final appointment =
                          controller.filteredAppointments[index];

                      return AppointmentCard(
                        appointment: appointment,
                        onViewDetails: () {
                          Get.toNamed(
                            AppRoutes.appointmentDetail,
                            arguments: appointment,
                          );
                        },
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
