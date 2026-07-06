import 'package:get/get.dart';
import 'package:wecare/models/appointment_model.dart';

import 'doctor_controller.dart';

class AppointmentDetailController extends GetxController {
  final DoctorController doctorController = Get.find();

  late AppointmentModel appointment;

  final selectedStatus = AppointmentStatus.waiting.obs;

  @override
  void onInit() {
    super.onInit();

    appointment = Get.arguments as AppointmentModel;
    selectedStatus.value = appointment.status;
  }

  Future<void> saveChanges() async {
    try {
      print("1. Save button clicked");

      await doctorController.updateStatus(appointment.id, selectedStatus.value);

      print("2. Update completed");

      Get.back();

      print("3. Screen closed");

      Get.snackbar(
        "Success",
        "Appointment updated successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, stackTrace) {
      print("ERROR: $e");
      print(stackTrace);

      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }
}
