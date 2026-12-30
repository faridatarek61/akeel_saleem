import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';

class DoctorSlotsModel {
  final String date;
  final int durationMinutes;
  final List<AppointmentModel> slots;

  const DoctorSlotsModel({
    this.date = '',
    this.durationMinutes = 0,
    this.slots = const [],
  });

  factory DoctorSlotsModel.fromJson(Map<String, dynamic> json) {
    final rawDate = (json['date'] ?? '').toString().split('T').first;
    return DoctorSlotsModel(
      date: rawDate,
      durationMinutes: int.tryParse('${json['duration_minutes']}') ?? 0,
      slots: (json['slots'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(
            (e) => AppointmentModel.fromJson({
              ...e,
              if (e['date'] == null && rawDate.isNotEmpty) 'date': rawDate,
            }),
          )
          .toList(),
    );
  }
}
