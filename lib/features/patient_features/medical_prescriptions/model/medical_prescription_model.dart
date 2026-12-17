

import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';

class PrescriptionModel {
  final int id;
  final String medicationName;
  final String brandName;
  final num dosage;
  final String dosageUnit;
  final String frequency;
  final String duration;
  final String intakeTime;
  final DateTime date;
  final DoctorModel doctor;

  const PrescriptionModel({
    required this.id,
    required this.medicationName,
    required this.brandName,
    required this.dosage,
    required this.dosageUnit,
    required this.frequency,
    required this.duration,
    required this.intakeTime,
    required this.date,
    required this.doctor,
  });


  String get displayName => '$medicationName ($brandName)';


  String get dosageText => '$dosage $dosageUnit';

  factory PrescriptionModel.fromJson(Map<String, dynamic> json) =>
      PrescriptionModel(
        id: json['id'] ?? '',
        medicationName: json['medication_name'] ?? '',
        brandName: json['brand_name'] ?? '',
        dosage: json['dosage'] ?? 0,
        dosageUnit: json['dosage_unit'] ?? '',
        frequency: json['frequency'] ?? '',
        duration: json['duration'] ?? '',
        intakeTime: json['intake_time'] ?? '',
        date: DateTime.parse(json['date']),
        doctor: DoctorModel.fromJson(json['doctor'] ?? {}),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'medication_name': medicationName,
    'brand_name': brandName,
    'dosage': dosage,
    'dosage_unit': dosageUnit,
    'frequency': frequency,
    'duration': duration,
    'intake_time': intakeTime,
    'date': date.toIso8601String(),
    'doctor': doctor.toJson(),
  };
}