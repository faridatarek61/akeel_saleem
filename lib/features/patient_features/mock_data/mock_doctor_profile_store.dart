import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';


class MockDoctorProfileStore {
  MockDoctorProfileStore._();

  static bool simulateError = false;

  static const Duration delay = Duration(milliseconds: 800);

  static DoctorProfileModel profile = const DoctorProfileModel(
    id: 1,
    fullName: 'د. أحمد حسن',
    specialization: 'استشاري طب نفسي',
    workplace: 'مركز الرياض الطبي',
    imageUrl: 'https://i.pravatar.cc/300?img=12',
    bio: 'استشاري طب نفسي يقدم خدمات التقييم والتشخيص والعلاج النفسي، '
        'ويساعد المرضى على التعامل مع التحديات النفسية وتحسين جودة حياتهم '
        'من خلال رعاية متخصصة وداعمة.',
    rating: 4.9,
    reviewsCount: 214,
    sessionPrice: 250,
    yearsOfExperience: 12,
    licenseNumber: 'SCFHS-482193',
    notificationsEnabled: true,
    availabilitySummary: [
      DoctorAvailabilitySummary(
        daysLabel: 'الأحد - الخميس',
        hoursLabel: '09:00 - 17:00',
      ),
      DoctorAvailabilitySummary(
        daysLabel: 'السبت',
        hoursLabel: '10:00 - 14:00',
      ),
    ],
    availability: [],
  );
}
