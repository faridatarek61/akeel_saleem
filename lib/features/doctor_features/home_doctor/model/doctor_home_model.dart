import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';

class DoctorHomeModel {
  final int doctorId;
  final String doctorName;
  final String doctorImage;
  final String specialty;
  final int newRequestsCount;
  final int todayAppointmentsCount;
  final int totalPatientsCount;
  final int completedSessionsCount;
  final double totalEarnings;
  final BookingModel? upcomingAppointment;
  final List<BookingModel> newestBookings;

  const DoctorHomeModel({
    this.doctorId = 0,
    this.doctorName = '',
    this.doctorImage = '',
    this.specialty = '',
    this.newRequestsCount = 0,
    this.todayAppointmentsCount = 0,
    this.totalPatientsCount = 0,
    this.completedSessionsCount = 0,
    this.totalEarnings = 0,
    this.upcomingAppointment,
    this.newestBookings = const [],
  });

  factory DoctorHomeModel.fromJson(Map<String, dynamic> json) {
    final upcomingJson = json['upcoming_appointment'];
    return DoctorHomeModel(
      doctorId: int.tryParse('${json['doctor_id'] ?? json['id']}') ?? 0,
      doctorName: json['doctor_name'] ?? json['name'] ?? '',
      doctorImage: json['doctor_image'] ?? json['image'] ?? '',
      specialty: json['specialty'] ?? '',
      newRequestsCount: int.tryParse('${json['new_requests_count']}') ?? 0,
      todayAppointmentsCount:
          int.tryParse('${json['today_appointments_count']}') ?? 0,
      totalPatientsCount: int.tryParse('${json['total_patients_count']}') ?? 0,
      completedSessionsCount:
          int.tryParse('${json['completed_sessions_count']}') ?? 0,
      totalEarnings: double.tryParse('${json['total_earnings']}') ?? 0,
      upcomingAppointment: upcomingJson is Map<String, dynamic>
          ? BookingModel.fromJson(upcomingJson)
          : null,
      newestBookings: (json['newest_bookings'] as List? ?? [])
          .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
