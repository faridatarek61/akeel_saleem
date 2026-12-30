import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
class BookingModel {
  final String clinicLocation;
  final int id;
  final int doctorId;
  final String doctorName;
  final String doctorImage;
  final String specialty;
  final double sessionPrice;
  final String bookingType;
  final String paymentMethod;
  final AppointmentStatus status;
  final List<AppointmentModel> slots;


  final int patientId;
  final String patientName;
  final String patientImage;

  const BookingModel({
    this.clinicLocation = '',
    required this.id,
    required this.doctorName,
    this.doctorId = 0,
    this.doctorImage = '',
    this.specialty = '',
    this.sessionPrice = 0,
    this.bookingType = '',
    this.paymentMethod = '',
    this.status = AppointmentStatus.upcoming,
    this.slots = const [],
    this.patientId = 0,
    this.patientName = '',
    this.patientImage = '',
  });

  BookingModel copyWith({
    String? doctorName,
    String? doctorImage,
    String? specialty,
    String? bookingType,
    String? paymentMethod,
    AppointmentStatus? status,
    List<AppointmentModel>? slots,
    int? patientId,
    String? patientName,
    String? patientImage,
  }) {
    return BookingModel(
      id: id,
      doctorId: doctorId,
      doctorName: doctorName ?? this.doctorName,
      doctorImage: doctorImage ?? this.doctorImage,
      specialty: specialty ?? this.specialty,
      sessionPrice: sessionPrice,
      clinicLocation: clinicLocation,
      bookingType: bookingType ?? this.bookingType,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      slots: slots ?? this.slots,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      patientImage: patientImage ?? this.patientImage,
    );
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] is Map<String, dynamic>
        ? json['doctor'] as Map<String, dynamic>
        : null;
    final rawSpecialty = json['specialty'] ?? doctor?['specialty'];
    final specialtyTitle = rawSpecialty is Map
        ? rawSpecialty['title']?.toString() ?? ''
        : rawSpecialty?.toString() ?? '';

    final rawSlots = (json['slots'] as List? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(AppointmentModel.fromJson)
        .toList();

    final slots = rawSlots.isNotEmpty
        ? rawSlots
        : (json['date'] != null
            ? [AppointmentModel.fromJson(json)]
            : <AppointmentModel>[]);

    return BookingModel(
      clinicLocation: json['clinic_location']?.toString() ?? '',
      id: int.tryParse('${json['id']}') ?? 0,
      doctorId: int.tryParse('${json['doctor_id'] ?? doctor?['id']}') ?? 0,
      doctorName: (json['doctor_name'] ?? doctor?['name'] ?? json['name'])
              ?.toString() ??
          '',
      doctorImage: (json['doctor_image'] ??
                  doctor?['photo'] ??
                  doctor?['image'] ??
                  json['photo'] ??
                  json['image'])
              ?.toString() ??
          '',
      specialty: specialtyTitle,
      sessionPrice: double.tryParse(
            '${json['session_price'] ?? json['price'] ?? doctor?['price']}',
          ) ??
          0,
      bookingType: json['booking_type']?.toString() ?? '',
      paymentMethod: json['payment_method']?.toString() ?? '',
      status: AppointmentStatus.fromValue(json['status']),
      slots: slots,
      patientId: int.tryParse('${json['patient_id']}') ?? 0,
      patientName: json['patient_name']?.toString() ?? '',
      patientImage: json['patient_image']?.toString() ?? '',
    );
  }

  AppointmentModel? get firstSlot => slots.isEmpty ? null : slots.first;
  DateTime? get startDateTime => firstSlot?.startDateTime;

  bool get canModify =>
      displayStatus == AppointmentStatus.upcoming ||
          displayStatus == AppointmentStatus.startingSoon;

  AppointmentStatus get displayStatus {
    if (status != AppointmentStatus.upcoming) return status;

    final start = firstSlot?.startDateTime;
    final end = firstSlot?.endDateTime;
    if (start == null || end == null) return status;

    final now = DateTime.now();
    if (now.isAfter(start) && now.isBefore(end)) {
      return AppointmentStatus.inProgress;
    }
    if (start.isAfter(now) && start.difference(now).inMinutes <= 15) {
      return AppointmentStatus.startingSoon;
    }
    return status;
  }
}