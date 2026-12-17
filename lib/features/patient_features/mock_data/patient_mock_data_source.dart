import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/model/doctor_home_model.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/shared_features/auth/login/model/login_data.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:flutter_mock_data/flutter_mock_data.dart';
import 'package:injectable/injectable.dart';
/// Generates and caches realistic mock data for patient features via [MockData].
@LazySingleton(env: [AppDataEnv.mock])
class PatientMockDataSource {
  static const List<String> _specialties = [
    'استشاري الطب النفسي',
    'أخصائي العلاج المعرفي السلوكي',
    'استشاري طب نفس الأطفال والمراهقين',
    'أخصائي الإرشاد الأسري والنفسي',
    'استشاري علاج اضطرابات القلق والاكتئاب',
    'أخصائي الصحة النفسية والتأهيل',
  ];

  static const List<(String, String)> _timeRanges = [
    ('09:00', '09:30'),
    ('11:00', '11:30'),
    ('14:00', '14:30'),
    ('17:00', '17:30'),
  ];

  static const List<String> _patientNames = [
    'محمد أحمد',
    'سارة علي',
    'يوسف خالد',
    'نورة عبدالله',
    'عمر حسن',
    'ليلى إبراهيم',
  ];

  late final List<DoctorModel> _doctors = _buildDoctors();
  late final List<BookingModel> _appointments = _buildAppointments();
  late final List<PrescriptionModel> _prescriptions = _buildPrescriptions();
  late final List<String> _patientImages = List.generate(
    _patientNames.length,
    (_) => MockData.image(category: 'people'),
  );
  late final String _doctorHomeImage = MockData.image(category: 'people');
  late UserModel _currentUser = _buildDefaultUser();
  late final Map<String, UserModel> _usersByEmail = {
    _currentUser.email.toLowerCase(): _currentUser,
  };

  List<DoctorModel> get doctors => _doctors;
  List<BookingModel> get appointments => _appointments;
  List<PrescriptionModel> get prescriptions => _prescriptions;
  UserModel get currentUser => _currentUser;

  List<BookingModel> get doctorAppointments => List.generate(
        _appointments.length,
        (i) => _appointments[i].copyWith(
          patientId: 500 + i,
          patientName: _patientNames[i % _patientNames.length],
          patientImage: _patientImages[i % _patientImages.length],
        ),
      );

  DoctorHomeModel buildDoctorHomeData() {
    final now = DateTime.now();
    final bookings = doctorAppointments;

    final activeUpcoming = bookings.where((b) {
      final slot = b.firstSlot;
      if (slot == null || b.status != AppointmentStatus.upcoming) return false;
      final start = slot.startDateTime;
      final end = slot.endDateTime ?? start;
      return start != null && end != null && end.isAfter(now);
    }).toList()
      ..sort((a, b) => a.startDateTime!.compareTo(b.startDateTime!));

    final todayCount = bookings.where((b) {
      if (b.status == AppointmentStatus.cancelled) return false;
      final start = b.startDateTime;
      return start != null &&
          start.year == now.year &&
          start.month == now.month &&
          start.day == now.day;
    }).length;

    final newRequestsCount = bookings
        .where((b) => b.status == AppointmentStatus.upcoming)
        .length;

    final completedCount = bookings
        .where((b) => b.status == AppointmentStatus.completed)
        .length;

    final totalPatients = bookings.map((b) => b.patientId).toSet().length;

    final totalEarnings = bookings
        .where(
          (b) =>
              b.status != AppointmentStatus.cancelled &&
              b.status != AppointmentStatus.noShow,
        )
        .fold<double>(0, (sum, b) => sum + b.sessionPrice);

    final sortedBookings = [...bookings]
      ..sort((a, b) {
        final x = a.startDateTime;
        final y = b.startDateTime;
        if (x == null && y == null) return 0;
        if (x == null) return 1;
        if (y == null) return -1;
        return y.compareTo(x);
      });

    return DoctorHomeModel(
      doctorId: 1,
      doctorName: 'د. أحمد سالم',
      doctorImage: _doctorHomeImage,
      specialty: _specialties.first,
      newRequestsCount: newRequestsCount,
      todayAppointmentsCount: todayCount,
      totalPatientsCount: totalPatients,
      completedSessionsCount: completedCount,
      totalEarnings: totalEarnings,
      upcomingAppointment:
          activeUpcoming.isEmpty ? null : activeUpcoming.first,
      newestBookings: sortedBookings,
    );
  }

  // ─────────────────────────── المستخدم والبروفايل ───────────────────────────

  UserModel _buildDefaultUser() {
    MockData.setLocale(MockLocale.ar);
    final email = MockData.email(locale: MockLocale.ar);
    final phone = MockData.phone(countryCode: '+966', locale: MockLocale.ar);

    return UserModel(
      uid: 'mock_patient_1',
      fullName: MockData.fullName(locale: MockLocale.ar),
      emailNumber: phone,
      email: email,
      phone: phone,
      imageUrl: MockData.image(category: 'people'),
      yearsOfExperience: 0,
      professionalLicenseNumber: '',
      specialization: '',
      workplace: '',
      consultationPrice: 0,
      acceptedTerms: true,
      isemailVerified: true,
      accountStatus: 'active',
    );
  }

  LoginData? login({
    required String email,
    required String password,
  }) {
    final normalized = email.trim().toLowerCase();
    final existing = _usersByEmail[normalized];

    if (existing != null) {
      if (existing.password != null &&
          existing.password!.isNotEmpty &&
          existing.password != password) {
        return null;
      }
      _currentUser = existing;
    } else {
      _currentUser = _currentUser.copyWith(
        email: email.trim(),
        password: password,
      );
      _usersByEmail[normalized] = _currentUser;
    }

    return LoginData(
      user: _currentUser,
      token: 'mock_token_${_currentUser.uid}',
      isExpired: false,
    );
  }

  UserModel register({
    required String name,
    required String email,
    required String password,
    String phone = '',
  }) {
    MockData.setLocale(MockLocale.ar);
    final normalized = email.trim().toLowerCase();
    final resolvedPhone = phone.isNotEmpty
        ? phone
        : MockData.phone(countryCode: '+966', locale: MockLocale.ar);

    final user = UserModel(
      uid: 'mock_patient_${_usersByEmail.length + 1}',
      fullName: name.trim(),
      emailNumber: resolvedPhone,
      email: email.trim(),
      phone: resolvedPhone,
      password: password,
      imageUrl: MockData.image(category: 'people'),
      yearsOfExperience: 0,
      professionalLicenseNumber: '',
      specialization: '',
      workplace: '',
      consultationPrice: 0,
      acceptedTerms: true,
      isemailVerified: true,
      accountStatus: 'active',
    );

    _usersByEmail[normalized] = user;
    _currentUser = user;
    return user;
  }

  UserModel updateProfile({
    String? name,
    String? email,
    String? phone,
    String? newPassword,
  }) {
    final oldKey = _currentUser.email.toLowerCase();
    final nextEmail = (email != null && email.trim().isNotEmpty)
        ? email.trim()
        : _currentUser.email;
    final nextPhone = (phone != null && phone.trim().isNotEmpty)
        ? phone.trim()
        : _currentUser.phone;

    _currentUser = _currentUser.copyWith(
      fullName: (name != null && name.trim().isNotEmpty)
          ? name.trim()
          : _currentUser.fullName,
      email: nextEmail,
      phone: nextPhone,
      emailNumber: nextPhone,
      password: (newPassword != null && newPassword.isNotEmpty)
          ? newPassword
          : _currentUser.password,
    );

    _usersByEmail.remove(oldKey);
    _usersByEmail[nextEmail.toLowerCase()] = _currentUser;
    return _currentUser;
  }

  UserModel? resetUserPassword({
    required String email,
    required String newPassword,
  }) {
    final normalized = email.trim().toLowerCase();
    final existing = _usersByEmail[normalized];
    if (existing == null) return _currentUser.copyWith(password: newPassword);

    final updated = existing.copyWith(password: newPassword);
    _usersByEmail[normalized] = updated;
    if (_currentUser.email.toLowerCase() == normalized) {
      _currentUser = updated;
    }
    return updated;
  }

  void syncCurrentUser(UserModel user) {
    _currentUser = user;
    if (user.email.isNotEmpty) {
      _usersByEmail[user.email.toLowerCase()] = user;
    }
  }

  DoctorModel? findDoctorById(int id) {
    for (final doctor in _doctors) {
      if (doctor.id == id) return doctor;
    }
    return null;
  }

  BookingModel? findBookingById(int id) {
    for (final booking in _appointments) {
      if (booking.id == id) return booking;
    }
    return null;
  }


  PrescriptionModel? findPrescriptionById(int id) {
    for (final prescription in _prescriptions) {
      if (prescription.id == id) return prescription;
    }
    return null;
  }

  int nextBookingId() {
    var maxId = 990;
    for (final booking in _appointments) {
      if (booking.id > maxId) maxId = booking.id;
    }
    return maxId + 1;
  }

  void addBooking(BookingModel booking) {
    _appointments.add(booking);
  }

  bool cancelBooking(int id) {
    final index = _appointments.indexWhere((e) => e.id == id);
    if (index == -1) return false;

    final oldBooking = _appointments[index];
    _appointments[index] = BookingModel(
      id: oldBooking.id,
      doctorId: oldBooking.doctorId,
      doctorName: oldBooking.doctorName,
      doctorImage: oldBooking.doctorImage,
      specialty: oldBooking.specialty,
      clinicLocation: oldBooking.clinicLocation,
      sessionPrice: oldBooking.sessionPrice,
      bookingType: oldBooking.bookingType,
      paymentMethod: oldBooking.paymentMethod,
      status: AppointmentStatus.cancelled,
      slots: oldBooking.slots,
    );
    return true;
  }

  BookingModel? updateBooking({
    required int id,
    required int slotId,
    required String date,
    required String startTime,
    required String endTime,
    required String bookingType,
  }) {
    final index = _appointments.indexWhere((b) => b.id == id);
    if (index == -1) return null;

    final updated = _appointments[index].copyWith(
      bookingType: bookingType,
      slots: [
        AppointmentModel(
          id: slotId,
          date: date,
          startTime: startTime,
          endTime: endTime,
          isBooked: true,
        ),
      ],
    );

    _appointments[index] = updated;
    return updated;
  }

  // ─────────────────────────── الدكاترة ───────────────────────────

  List<DoctorModel> _buildDoctors() {
    MockData.setLocale(MockLocale.ar);
    final now = DateTime.now();

    return List.generate(_specialties.length, (index) {
      final doctorId = index + 1;
      final slots = _buildDoctorSlots(now, doctorIndex: index);

      return DoctorModel(
        id: doctorId,
        name: 'د. ${MockData.fullName(locale: MockLocale.ar)}',
        specialty: _specialties[index],
        image: MockData.image(category: 'people'),
        clinicLocation: MockData.address(locale: MockLocale.ar),
        about: MockData.ensure(
          MockData.description(sentences: 3, locale: MockLocale.ar),
              () => 'خبرة واسعة في التشخيص والعلاج النفسي لمختلف الفئات العمرية.',
        ),
        rating: MockData.price(min: 4.2, max: 5.0, decimals: 1),
        reviewsCount: MockData.price(min: 18, max: 180, decimals: 0).toInt(),
        sessionPrice: MockData.price(min: 150, max: 500, decimals: 0),
        isAvailable: index != 4,
        slots: slots,
        bookingTypes: switch (index % 3) {
          0 => const [BookingType.inPerson, BookingType.online],
          1 => const [BookingType.online, BookingType.inPerson],
          _ => const [BookingType.online],
        },
      );
    });
  }

  List<AppointmentModel> _buildDoctorSlots(
      DateTime now, {
        required int doctorIndex,
      }) {
    final slots = <AppointmentModel>[];
    var slotId = doctorIndex * 100 + 1;

    for (final dayOffset in const [0, 1, 2, 3, 5]) {
      final day = DateTime(now.year, now.month, now.day + dayOffset);
      final dateStr = day.apiDate;

      for (var t = 0; t < _timeRanges.length; t++) {
        final (start, end) = _timeRanges[t];
        slots.add(
          AppointmentModel(
            id: slotId++,
            date: dateStr,
            startTime: start,
            endTime: end,
            // Leave most slots open, mark a few as booked to test disabled UI states.
            isBooked: (dayOffset + t + doctorIndex) % 5 == 0,
          ),
        );
      }
    }
    return slots;
  }

  // ─────────────────────────── الحجوزات ───────────────────────────

  List<BookingModel> _buildAppointments() {
    final now = DateTime.now();

    // (رقم الدكتور، فرق الأيام عن النهارده، رقم الوقت، الحالة)
    const plan = <(int, int, int, AppointmentStatus)>[
      (0, 1, 0, AppointmentStatus.upcoming),
      (1, 3, 1, AppointmentStatus.upcoming),
      (2, -2, 2, AppointmentStatus.completed),
      (0, -5, 3, AppointmentStatus.cancelled),
      (1, -7, 1, AppointmentStatus.noShow),
    ];

    final bookings = List.generate(plan.length, (i) {
      final (doctorIndex, dayOffset, rangeIndex, status) = plan[i];
      final day = DateTime(now.year, now.month, now.day + dayOffset);
      final (start, end) = _timeRanges[rangeIndex];

      return _booking(
        id: 900 + i,
        doctor: _doctors[doctorIndex],
        status: status,
        date: day.apiDate,
        start: start,
        end: end,
      );
    });

    // موعد بعد 10 دقايق لتجربة بادج "يبدو قريبا" (امسحه لو مش عايزه)
    final soon = now.add(const Duration(minutes: 10));
    bookings.add(
      _booking(
        id: 990,
        doctor: _doctors[3],
        status: AppointmentStatus.upcoming,
        date: soon.apiDate,
        start: _hhmm(soon),
        end: _hhmm(soon.add(const Duration(minutes: 30))),
      ),
    );

    // موعد جاري الآن لتجربة فلتر وبادج "جاري الآن"
    final ongoingStart = now.subtract(const Duration(minutes: 10));
    bookings.add(
      _booking(
        id: 991,
        doctor: _doctors[4],
        status: AppointmentStatus.upcoming,
        date: ongoingStart.apiDate,
        start: _hhmm(ongoingStart),
        end: _hhmm(ongoingStart.add(const Duration(minutes: 30))),
      ),
    );

    return bookings;
  }

  BookingModel _booking({
    required int id,
    required DoctorModel doctor,
    required AppointmentStatus status,
    required String date,
    required String start,
    required String end,
  }) {
    return BookingModel(
      id: id,
      doctorId: doctor.id,
      doctorName: doctor.name,
      doctorImage: doctor.image,
      specialty: doctor.specialty,
      clinicLocation: doctor.clinicLocation,
      sessionPrice: doctor.sessionPrice,
      bookingType: doctor.bookingTypes.first.value,
      paymentMethod: 'cash',
      status: status,
      slots: [
        AppointmentModel(
          id: id,
          date: date,
          startTime: start,
          endTime: end,
          isBooked: true,
        ),
      ],
    );
  }

  // ─────────────────────────── الوصفات الطبية ───────────────────────────

  List<PrescriptionModel> _buildPrescriptions() {
    final now = DateTime.now();

    // (رقم الدكتور، فرق الأيام عن النهارده)
    const plan = <(int, int)>[
      (0, -10),
      (1, -40),
      (2, -120),
    ];

    return List.generate(plan.length, (i) {
      final (doctorIndex, dayOffset) = plan[i];

      return PrescriptionModel(
        id: 700 + i,
        medicationName: 'سيرترالين',
        brandName: 'زولوفت',
        dosage: 50,
        dosageUnit: 'مجم',
        frequency: 'مرة واحدة يومياً',
        duration: '3 أشهر',
        intakeTime: 'الصباح مع الطعام',
        date: DateTime(now.year, now.month, now.day + dayOffset),
        doctor: _doctors[doctorIndex],
      );
    });
  }

  String _hhmm(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}