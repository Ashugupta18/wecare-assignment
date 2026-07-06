import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:wecare/models/nurse_model.dart';
import '../../../models/appointment_model.dart';
import '../repositories/doctor_repository.dart';

class DoctorController extends GetxController {
  final DoctorRepository repository = DoctorRepository();

  final appointments = <AppointmentModel>[].obs;

  final searchController = TextEditingController().obs;

  final searchText = "".obs;

  final selectedStatus = "All".obs;

  @override
  void onInit() {
    super.onInit();

    repository.getAppointments().listen((data) {
      appointments.assignAll(data);
    });
  }

  Future<void> updateStatus(
    String appointmentId,
    AppointmentStatus status,
  ) async {
    await repository.updateAppointmentStatus(appointmentId, status);
  }

  List<AppointmentModel> get filteredAppointments {
    var list = appointments;

    if (selectedStatus.value != "All") {
      list = list
          .where((appointment) {
            return appointment.status.name == selectedStatus.value;
          })
          .toList()
          .obs;
    }

    if (searchText.value.isNotEmpty) {
      list = list
          .where((appointment) {
            return appointment.patientName.toLowerCase().contains(
              searchText.value.toLowerCase(),
            );
          })
          .toList()
          .obs;
    }

    return list;
  }

  final nurses = [
    NurseModel(id: "nurse_001", name: "Siya Patel"),
    NurseModel(id: "nurse_002", name: "Esha Shah"),
    NurseModel(id: "nurse_003", name: "Janvi Mehta"),
  ];

  Future<void> assignNurse(
    AppointmentModel appointment,
    NurseModel nurse,
  ) async {
    await repository.assignNurse(appointmentId: appointment.id, nurse: nurse);

    Get.back();

    Get.snackbar("Success", "${nurse.name} assigned successfully");
  }
}
