class AppointmentModel {
  final int? id;
  final int doctorId;
  final String doctorName;
  final int appointmentDate;
  final String appointmentMonth;
  final int appointmentYear;
  final String appointmentTime;
  final String patientType;
  final String fullName;
  final int age;
  final String gender;
  final String problemDescription;
  final String? createdAt;

  AppointmentModel({
    this.id,
    required this.doctorId,
    required this.doctorName,
    required this.appointmentDate,
    required this.appointmentMonth,
    required this.appointmentYear,
    required this.appointmentTime,
    required this.patientType,
    required this.fullName,
    required this.age,
    required this.gender,
    required this.problemDescription,
    this.createdAt,
  });

  Map<String, String> toRequestBody() {
    return {
      'doctor_id': doctorId.toString(),
      'doctor_name': doctorName,
      'appointment_date': appointmentDate.toString(),
      'appointment_month': appointmentMonth,
      'appointment_year': appointmentYear.toString(),
      'appointment_time': appointmentTime,
      'patient_type': patientType,
      'full_name': fullName,
      'age': age.toString(),
      'gender': gender,
      'problem_description': problemDescription,
    };
  }

  factory AppointmentModel.fromJson(Map json) {
    return AppointmentModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      doctorId: int.tryParse(json['doctor_id']?.toString() ?? '') ?? 0,
      doctorName: json['doctor_name']?.toString() ?? '',
      appointmentDate:
          int.tryParse(json['appointment_date']?.toString() ?? '') ?? 0,
      appointmentMonth: json['appointment_month']?.toString() ?? '',
      appointmentYear:
          int.tryParse(json['appointment_year']?.toString() ?? '') ?? 0,
      appointmentTime: json['appointment_time']?.toString() ?? '',
      patientType: json['patient_type']?.toString() ?? '',
      fullName: json['full_name']?.toString() ?? '',
      age: int.tryParse(json['age']?.toString() ?? '') ?? 0,
      gender: json['gender']?.toString() ?? '',
      problemDescription: json['problem_description']?.toString() ?? '',
      createdAt: json['created_at']?.toString(),
    );
  }
}
