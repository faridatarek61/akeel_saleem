import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';

class AppointmentModel {
  final int id;
  final String date;
  final String startTime;
  final String endTime;
  final bool isBooked;

  const AppointmentModel({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.isBooked = false,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: int.tryParse('${json['id']}') ?? 0,
      date: ('${json['date'] ?? ''}').split('T').first,
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      isBooked: json['is_booked'] == true || json['is_booked'] == 1,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date,
    'start_time': startTime,
    'end_time': endTime,
    'is_booked': isBooked,
  };


  DateTime? get startDateTime => DateTime.tryParse('$date $startTime');


  DateTime? get endDateTime => DateTime.tryParse('$date $endTime');
}