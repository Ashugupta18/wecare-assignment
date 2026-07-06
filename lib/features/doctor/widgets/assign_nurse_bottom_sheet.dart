import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/doctor_controller.dart';
import '../../../models/appointment_model.dart';

class AssignNurseBottomSheet extends GetView<DoctorController> {
  final AppointmentModel appointment;

  const AssignNurseBottomSheet({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: controller.nurses.length,
        itemBuilder: (_, index) {
          final nurse = controller.nurses[index];

          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(nurse.name),
            onTap: () {
              controller.assignNurse(appointment, nurse);
            },
          );
        },
      ),
    );
  }
}
