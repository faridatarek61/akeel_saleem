class PatientDetailsModel {
  final int id;
  final String name;
  final String image;
  final int age;
  final String gender;
  final String phone;
  final String city;
  final String visitReason;
  final String medicalSummary;
  final List<PatientVisitModel> visits;
  final List<PatientPrescriptionModel> prescriptions;

  const PatientDetailsModel({
    required this.id,
    required this.name,
    this.image = '',
    this.age = 0,
    this.gender = '',
    this.phone = '',
    this.city = '',
    this.visitReason = '',
    this.medicalSummary = '',
    this.visits = const [],
    this.prescriptions = const [],
  });

  factory PatientDetailsModel.fromJson(Map<String, dynamic> json) {
    return PatientDetailsModel(
      id: int.tryParse('${json['id']}') ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      age: int.tryParse('${json['age']}') ?? 0,
      gender: json['gender'] ?? '',
      phone: json['phone'] ?? '',
      city: json['city'] ?? '',
      visitReason: json['visit_reason'] ?? '',
      medicalSummary: json['medical_summary'] ?? '',
      visits: (json['visits'] as List? ?? [])
          .map((e) => PatientVisitModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      prescriptions: (json['prescriptions'] as List? ?? [])
          .map((e) =>
          PatientPrescriptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class PatientVisitModel {
  final String date;
  final String time;

  const PatientVisitModel({required this.date, required this.time});

  factory PatientVisitModel.fromJson(Map<String, dynamic> json) {
    return PatientVisitModel(
      date: json['date'] ?? '',
      time: json['time'] ?? '',
    );
  }
}

class PatientPrescriptionModel {
  final int id;
  final String code;
  final String date;
  final String note;
  final String image;

  const PatientPrescriptionModel({
    required this.id,
    required this.code,
    this.date = '',
    this.note = '',
    this.image = '',
  });

  factory PatientPrescriptionModel.fromJson(Map<String, dynamic> json) {
    return PatientPrescriptionModel(
      id: int.tryParse('${json['id']}') ?? 0,
      code: json['code'] ?? '',
      date: json['date'] ?? '',
      note: json['note'] ?? '',
      image: json['image'] ?? '',
    );
  }
}