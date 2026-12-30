import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';

class UserHomeModel {
  final BookingModel? nextAppointment;
  final List<DoctorModel> topDoctors;
  final int unreadNotifications;

  const UserHomeModel({
    this.nextAppointment,
    this.topDoctors = const [],
    this.unreadNotifications = 0,
  });

  factory UserHomeModel.fromJson(Map<String, dynamic> json) {
    final nextJson = json['next_appointment'];
    return UserHomeModel(
      nextAppointment: nextJson is Map<String, dynamic>
          ? BookingModel.fromJson(nextJson)
          : null,
      topDoctors: (json['top_doctors'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(DoctorModel.fromJson)
          .toList(),
      unreadNotifications:
          int.tryParse('${json['unread_notifications']}') ?? 0,
    );
  }
}
