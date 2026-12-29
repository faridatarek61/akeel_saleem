import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/model/doctor_home_model.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/mock_doctor_profile_store.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/shared_features/auth/login/model/login_data.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:flutter_mock_data/flutter_mock_data.dart';
import 'package:injectable/injectable.dart';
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

  static const List<(String, String, int, String, String, String, String)>
      _patientSeeds = [
    (
      'محمد أحمد',
      'ذكر',
      34,
      '+966 50 123 4567',
      'الرياض',
      'قلق وتوتر مستمر',
      'يعاني المريض من توتر مزمن وصعوبة في التركيز، تم البدء بخطة علاج معرفي سلوكي.',
    ),
    (
      'سارة علي',
      'أنثى',
      29,
      '+966 55 234 5678',
      'جدة',
      'صعوبة في النوم وأرق',
      'أرق متكرر منذ شهرين مع تحسن تدريجي بعد تنظيم عادات النوم.',
    ),
    (
      'يوسف خالد',
      'ذكر',
      41,
      '+966 54 345 6789',
      'الدمام',
      'متابعة جلسات العلاج السلوكي',
      'التزام ممتاز بالجلسات الأسبوعية وتحسن ملحوظ في إدارة ضغوط العمل.',
    ),
    (
      'نورة عبدالله',
      'أنثى',
      58,
      '+966 56 310 4477',
      'الرياض',
      'متابعة الغدة الدرقية والقلق',
      'متابعة منتظمة لقصور الغدة الدرقية وتأثيره على المزاج العام.',
    ),
    (
      'عمر حسن',
      'ذكر',
      26,
      '+966 53 456 7890',
      'مكة',
      'نوبات هلع متكررة',
      'انخفاض عدد نوبات الهلع خلال الأسبوعين الماضيين مع تمارين التنفس.',
    ),
    (
      'ليلى إبراهيم',
      'أنثى',
      37,
      '+966 59 567 8901',
      'المدينة المنورة',
      'استشارة أسرية ونفسية',
      'جلسات إرشاد أسري لتحسين التواصل والتوازن النفسي.',
    ),
    (
      'فاطمة سعيد',
      'أنثى',
      32,
      '+966 58 678 9012',
      'أبها',
      'إرهاق نفسي وضغط عمل',
      'متابعة دورية للتعامل مع الاحتراق الوظيفي واستعادة النشاط.',
    ),
  ];

  late final List<DoctorModel> _doctors = _buildDoctors();
  late final List<PatientDetailsModel> _patients = _buildPatients();
  late final List<BookingModel> _appointments = _buildAppointments();
  late final List<PrescriptionModel> _prescriptions = _buildPrescriptions();
  late UserModel _currentUser = _buildDefaultUser();
  late final Map<String, UserModel> _usersByEmail = {
    _currentUser.email.toLowerCase(): _currentUser,
  };

  List<DoctorModel> get doctors => _doctors;
  List<BookingModel> get appointments => _appointments;
  List<PrescriptionModel> get prescriptions => _prescriptions;
  UserModel get currentUser => _currentUser;

  List<BookingModel> get doctorAppointments => List.unmodifiable(_appointments);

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

    final doctorProfile = MockDoctorProfileStore.profile;

    return DoctorHomeModel(
      doctorId: doctorProfile.id,
      doctorName: doctorProfile.fullName,
      doctorImage: doctorProfile.imageUrl,
      specialty: doctorProfile.specialization,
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


  PatientDetailsModel? findPatientDetailsById(int id) {
    for (final patient in _patients) {
      if (patient.id == id) return patient;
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
    final resolved = booking.patientId == 0
        ? booking.copyWith(
            patientId: 500,
            patientName: _currentUser.fullName,
            patientImage: _currentUser.imageUrl ?? '',
          )
        : booking;
    _appointments.add(resolved);

    final bookedSlotId = resolved.firstSlot?.id;
    if (bookedSlotId != null) {
      _setDoctorSlotBooked(resolved.doctorId, bookedSlotId, true);
    }
  }

  bool cancelBooking(int id) {
    final index = _appointments.indexWhere((e) => e.id == id);
    if (index == -1) return false;

    final oldBooking = _appointments[index];
    _appointments[index] = oldBooking.copyWith(
      status: AppointmentStatus.cancelled,
    );

    final bookedSlotId = oldBooking.firstSlot?.id;
    if (bookedSlotId != null) {
      _setDoctorSlotBooked(oldBooking.doctorId, bookedSlotId, false);
    }
    return true;
  }

  void _setDoctorSlotBooked(int doctorId, int slotId, bool isBooked) {
    final docIndex = _doctors.indexWhere((d) => d.id == doctorId);
    if (docIndex == -1) return;
    final doctor = _doctors[docIndex];
    final updatedSlots = doctor.slots
        .map(
          (s) => s.id == slotId
              ? AppointmentModel(
                  id: s.id,
                  date: s.date,
                  startTime: s.startTime,
                  endTime: s.endTime,
                  isBooked: isBooked,
                )
              : s,
        )
        .toList();
    _doctors[docIndex] = DoctorModel(
      id: doctor.id,
      name: doctor.name,
      specialty: doctor.specialty,
      image: doctor.image,
      clinicLocation: doctor.clinicLocation,
      about: doctor.about,
      rating: doctor.rating,
      reviewsCount: doctor.reviewsCount,
      sessionPrice: doctor.sessionPrice,
      isAvailable: doctor.isAvailable,
      slots: updatedSlots,
      bookingTypes: doctor.bookingTypes,
    );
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

  BookingModel? updateConsultationStatus({
    required int bookingId,
    required int patientId,
    required int doctorId,
    required bool isStart,
  }) {
    var index = _appointments.indexWhere((b) => b.id == bookingId);
    if (index == -1) {
      index = _appointments.indexWhere(
        (b) => b.patientId == patientId && b.doctorId == doctorId,
      );
    }
    if (index == -1) return null;

    final updated = _appointments[index].copyWith(
      status: isStart
          ? AppointmentStatus.inProgress
          : AppointmentStatus.completed,
    );
    _appointments[index] = updated;
    return updated;
  }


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
            isBooked: (dayOffset + t + doctorIndex) % 5 == 0,
          ),
        );
      }
    }
    return slots;
  }


  List<PatientDetailsModel> _buildPatients() {
    return List.generate(_patientSeeds.length, (i) {
      final (name, gender, age, phone, city, reason, summary) =
          _patientSeeds[i];
      final patientId = 500 + i;
      return PatientDetailsModel(
        id: patientId,
        name: name,
        image: MockData.image(category: 'people'),
        age: age,
        gender: gender,
        phone: phone,
        city: city,
        visitReason: reason,
        medicalSummary: summary,
        visits: [
          const PatientVisitModel(date: 'الإثنين، 14 سبتمبر', time: '2:00 م'),
          const PatientVisitModel(date: 'الخميس، 24 سبتمبر', time: '4:00 م'),
        ],
        prescriptions: [
          PatientPrescriptionModel(
            id: patientId * 10 + 1,
            code: 'Rx-2025-08${i + 1}',
            date: '١٤ أكتوبر ٢٠٢٥',
            note: 'حبة واحدة يومياً بعد وجبة الإفطار لمدة شهر.',
          ),
        ],
      );
    });
  }


  List<BookingModel> _buildAppointments() {
    final now = DateTime.now();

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
        patient: _patients[i % _patients.length],
        status: status,
        date: day.apiDate,
        start: start,
        end: end,
      );
    });

    final soon = now.add(const Duration(minutes: 10));
    bookings.add(
      _booking(
        id: 990,
        doctor: _doctors[3],
        patient: _patients[5],
        status: AppointmentStatus.upcoming,
        date: soon.apiDate,
        start: _hhmm(soon),
        end: _hhmm(soon.add(const Duration(minutes: 30))),
      ),
    );

    final ongoingStart = now.subtract(const Duration(minutes: 10));
    bookings.add(
      _booking(
        id: 991,
        doctor: _doctors[4],
        patient: _patients[6],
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
    required PatientDetailsModel patient,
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
      patientId: patient.id,
      patientName: patient.name,
      patientImage: patient.image,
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


  List<PrescriptionModel> _buildPrescriptions() {
    final now = DateTime.now();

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