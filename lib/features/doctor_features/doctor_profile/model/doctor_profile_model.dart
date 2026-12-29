import 'package:equatable/equatable.dart';

enum AvailabilitySlotStatus {
  available,
  booked,
  unavailable;

  String get value => name;

  static AvailabilitySlotStatus fromValue(String? raw) {
    switch (raw?.toLowerCase()) {
      case 'booked':
        return AvailabilitySlotStatus.booked;
      case 'unavailable':
        return AvailabilitySlotStatus.unavailable;
      case 'available':
      default:
        return AvailabilitySlotStatus.available;
    }
  }
}

class DoctorTimeSlot extends Equatable {
  final String time;
  final AvailabilitySlotStatus status;

  const DoctorTimeSlot({
    required this.time,
    this.status = AvailabilitySlotStatus.available,
  });

  bool get isAvailable => status == AvailabilitySlotStatus.available;
  bool get isBooked => status == AvailabilitySlotStatus.booked;
  bool get isUnavailable => status == AvailabilitySlotStatus.unavailable;

  DoctorTimeSlot copyWith({
    String? time,
    AvailabilitySlotStatus? status,
  }) {
    return DoctorTimeSlot(
      time: time ?? this.time,
      status: status ?? this.status,
    );
  }

  factory DoctorTimeSlot.fromJson(Map<String, dynamic> json) {
    return DoctorTimeSlot(
      time: '${json['time'] ?? ''}',
      status: AvailabilitySlotStatus.fromValue(json['status']?.toString()),
    );
  }

  Map<String, dynamic> toJson() => {
        'time': time,
        'status': status.value,
      };

  @override
  List<Object?> get props => [time, status];
}

class DoctorDayAvailability extends Equatable {
  final String date;
  final String dayName;
  final String fromTime;
  final String toTime;
  final List<DoctorTimeSlot> slots;

  const DoctorDayAvailability({
    required this.date,
    this.dayName = '',
    this.fromTime = '09:00',
    this.toTime = '17:00',
    this.slots = const [],
  });

  DateTime? get parsedDate => DateTime.tryParse(date);

  int get dayNumber => parsedDate?.day ?? 0;

  DoctorDayAvailability copyWith({
    String? date,
    String? dayName,
    String? fromTime,
    String? toTime,
    List<DoctorTimeSlot>? slots,
  }) {
    return DoctorDayAvailability(
      date: date ?? this.date,
      dayName: dayName ?? this.dayName,
      fromTime: fromTime ?? this.fromTime,
      toTime: toTime ?? this.toTime,
      slots: slots ?? this.slots,
    );
  }

  factory DoctorDayAvailability.fromJson(Map<String, dynamic> json) {
    return DoctorDayAvailability(
      date: '${json['date'] ?? ''}',
      dayName: '${json['day_name'] ?? ''}',
      fromTime: '${json['from_time'] ?? '09:00'}',
      toTime: '${json['to_time'] ?? '17:00'}',
      slots: (json['slots'] as List? ?? [])
          .map((e) => DoctorTimeSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date,
        'day_name': dayName,
        'from_time': fromTime,
        'to_time': toTime,
        'slots': slots.map((s) => s.toJson()).toList(),
      };

  @override
  List<Object?> get props => [date, dayName, fromTime, toTime, slots];
}

class DoctorAvailabilitySummary extends Equatable {
  final String daysLabel;
  final String hoursLabel;

  const DoctorAvailabilitySummary({
    required this.daysLabel,
    required this.hoursLabel,
  });

  factory DoctorAvailabilitySummary.fromJson(Map<String, dynamic> json) {
    return DoctorAvailabilitySummary(
      daysLabel: '${json['days_label'] ?? ''}',
      hoursLabel: '${json['hours_label'] ?? ''}',
    );
  }

  Map<String, dynamic> toJson() => {
        'days_label': daysLabel,
        'hours_label': hoursLabel,
      };

  @override
  List<Object?> get props => [daysLabel, hoursLabel];
}

class DoctorProfileModel extends Equatable {
  final int id;
  final String fullName;
  final String specialization;
  final String workplace;
  final String imageUrl;
  final String bio;
  final double rating;
  final int reviewsCount;
  final double sessionPrice;
  final int yearsOfExperience;
  final String licenseNumber;
  final bool notificationsEnabled;
  final List<DoctorAvailabilitySummary> availabilitySummary;
  final List<DoctorDayAvailability> availability;

  const DoctorProfileModel({
    this.id = 0,
    this.fullName = '',
    this.specialization = '',
    this.workplace = '',
    this.imageUrl = '',
    this.bio = '',
    this.rating = 0,
    this.reviewsCount = 0,
    this.sessionPrice = 0,
    this.yearsOfExperience = 0,
    this.licenseNumber = '',
    this.notificationsEnabled = true,
    this.availabilitySummary = const [],
    this.availability = const [],
  });

  DoctorProfileModel copyWith({
    int? id,
    String? fullName,
    String? specialization,
    String? workplace,
    String? imageUrl,
    String? bio,
    double? rating,
    int? reviewsCount,
    double? sessionPrice,
    int? yearsOfExperience,
    String? licenseNumber,
    bool? notificationsEnabled,
    List<DoctorAvailabilitySummary>? availabilitySummary,
    List<DoctorDayAvailability>? availability,
  }) {
    return DoctorProfileModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      specialization: specialization ?? this.specialization,
      workplace: workplace ?? this.workplace,
      imageUrl: imageUrl ?? this.imageUrl,
      bio: bio ?? this.bio,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      sessionPrice: sessionPrice ?? this.sessionPrice,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      availabilitySummary: availabilitySummary ?? this.availabilitySummary,
      availability: availability ?? this.availability,
    );
  }

  factory DoctorProfileModel.fromJson(Map<String, dynamic> json) {
    return DoctorProfileModel(
      id: int.tryParse('${json['id']}') ?? 0,
      fullName: '${json['full_name'] ?? json['name'] ?? ''}',
      specialization: '${json['specialization'] ?? json['specialty'] ?? ''}',
      workplace: '${json['workplace'] ?? json['clinic_location'] ?? ''}',
      imageUrl: '${json['image_url'] ?? json['image'] ?? ''}',
      bio: '${json['bio'] ?? json['about'] ?? ''}',
      rating: double.tryParse('${json['rating']}') ?? 0,
      reviewsCount: int.tryParse('${json['reviews_count']}') ?? 0,
      sessionPrice: double.tryParse(
            '${json['session_price'] ?? json['consultation_price']}',
          ) ??
          0,
      yearsOfExperience: int.tryParse('${json['years_of_experience']}') ?? 0,
      licenseNumber:
          '${json['license_number'] ?? json['professional_license_number'] ?? ''}',
      notificationsEnabled: json['notifications_enabled'] == null
          ? true
          : (json['notifications_enabled'] == true ||
              json['notifications_enabled'] == 1),
      availabilitySummary: (json['availability_summary'] as List? ?? [])
          .map(
            (e) =>
                DoctorAvailabilitySummary.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      availability: (json['availability'] as List? ?? [])
          .map(
            (e) => DoctorDayAvailability.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'specialization': specialization,
        'workplace': workplace,
        'image_url': imageUrl,
        'bio': bio,
        'rating': rating,
        'reviews_count': reviewsCount,
        'session_price': sessionPrice,
        'years_of_experience': yearsOfExperience,
        'license_number': licenseNumber,
        'notifications_enabled': notificationsEnabled,
        'availability_summary':
            availabilitySummary.map((e) => e.toJson()).toList(),
        'availability': availability.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [
        id,
        fullName,
        specialization,
        workplace,
        imageUrl,
        bio,
        rating,
        reviewsCount,
        sessionPrice,
        yearsOfExperience,
        licenseNumber,
        notificationsEnabled,
        availabilitySummary,
        availability,
      ];
}
