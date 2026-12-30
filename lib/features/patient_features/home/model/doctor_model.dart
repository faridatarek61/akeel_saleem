import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';

class DoctorModel {
  final int id;
  final String name;
  final String specialty;
  final String image;
  final String bio;
  final double rating;
  final int reviewsCount;
  final double sessionPrice;
  final bool isAvailable;
  final String clinicLocation;
  final List<AppointmentModel> slots;
  final List<BookingType> bookingTypes;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.image,
    required this.bio,
    required this.rating,
    required this.reviewsCount,
    required this.sessionPrice,
    required this.isAvailable,
    this.clinicLocation = '',
    this.slots = const [],
    this.bookingTypes = const [],
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    final rawSpecialty = json['specialty'];
    final specialtyTitle = rawSpecialty is Map
        ? rawSpecialty['title']?.toString() ?? ''
        : rawSpecialty?.toString() ?? '';

    return DoctorModel(
      id: int.tryParse('${json['id']}') ?? 0,
      name: json['name']?.toString() ?? '',
      specialty: specialtyTitle,
      image: (json['photo'] ?? json['image'])?.toString() ?? '',
      bio: json['bio']?.toString() ?? '',
      rating: double.tryParse('${json['rating']}') ?? 0,
      reviewsCount: int.tryParse('${json['reviews_count']}') ?? 0,
      sessionPrice:
          double.tryParse('${json['price'] ?? json['session_price']}') ?? 0,
      isAvailable: json['is_available'] == true || json['is_available'] == 1,
      clinicLocation: json['clinic_location']?.toString() ?? '',
      slots: (json['slots'] as List? ?? [])
          .map((e) => AppointmentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      bookingTypes: (json['booking_types'] as List? ?? [])
          .map((e) => BookingType.fromValue(e as String?))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'specialty': specialty,
    'image': image,
    'bio': bio,
    'rating': rating,
    'reviews_count': reviewsCount,
    'session_price': sessionPrice,
    'is_available': isAvailable,
    'clinic_location': clinicLocation,
    'slots': slots.map((e) => e.toJson()).toList(),
    'booking_types': bookingTypes.map((e) => e.value).toList(),
  };
}