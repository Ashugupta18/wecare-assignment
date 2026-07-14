enum AppointmentStatus { waiting, arrived, inProgress, completed }

class AppointmentModel {
  final String id;
  final String patientName;
  final String reason;
  final String appointmentTime;
  final AppointmentStatus status;
  final String assignedNurseId;
  final String assignedNurseName;
  final String doctorName;
  final String address;

  AppointmentModel({
    required this.id,
    required this.patientName,
    required this.reason,
    required this.appointmentTime,
    required this.status,
    required this.assignedNurseId,
    required this.assignedNurseName,
    required this.doctorName,
    required this.address,
  });

  factory AppointmentModel.fromMap(Map<String, dynamic> map) {
    return AppointmentModel(
      id: map['id'] ?? '',
      patientName: map['patientName'] ?? '',
      reason: map['reason'] ?? '',
      appointmentTime: map['appointmentTime'] ?? '',
      assignedNurseId: map["assignedNurseId"] ?? "",
      assignedNurseName: map["assignedNurseName"] ?? "",
      doctorName: map["doctorName"] ?? "",
      address: map["address"] ?? "",
      status: AppointmentStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => AppointmentStatus.waiting,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientName': patientName,
      'reason': reason,
      'appointmentTime': appointmentTime,
      'status': status.name,
      "assignedNurseId": assignedNurseId,
      "assignedNurseName": assignedNurseName,
      "doctorName": doctorName,
      "address": address,
    };
  }

  AppointmentModel copyWith({
    String? id,
    String? patientName,
    String? reason,
    String? appointmentTime,
    AppointmentStatus? status,
    String? assignedNurseId,
    String? assignedNurseName,
    String? doctorName,
    String? address,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      patientName: patientName ?? this.patientName,
      reason: reason ?? this.reason,
      appointmentTime: appointmentTime ?? this.appointmentTime,
      status: status ?? this.status,
      assignedNurseId: assignedNurseId ?? this.assignedNurseId,
      doctorName: doctorName ?? this.doctorName,
      assignedNurseName: assignedNurseName ?? this.assignedNurseName,
      address: address ?? this.address,
    );
  }
}
