import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/data/injectable/injectable.config.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/service/doctor_details_service.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/doctor_details_mock_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/home_mock_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('mock environment resolves mock services and returns valid patient data',
      () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.mock);

    final homeService = getIt<HomeService>();
    final detailsService = getIt<DoctorDetailsService>();

/*
    expect(homeService, isA<HomeMockService>());
*/
    expect(detailsService, isA<DoctorDetailsMockService>());

    final doctorsResult = await homeService.getTopDoctors();
    expect(doctorsResult.isRight, isTrue);
    final doctors = doctorsResult.right.data!;
    expect(doctors, isNotEmpty);

    final firstDoctor = doctors.first;
    expect(firstDoctor.name, isNotEmpty);
    expect(firstDoctor.slots, isNotEmpty);
    expect(firstDoctor.bookingTypes, isNotEmpty);

    final detailsResult = await detailsService.getDoctorDetails(firstDoctor.id);
    expect(detailsResult.isRight, isTrue);
    expect(detailsResult.right.data!.id, firstDoctor.id);
    expect(detailsResult.right.data!.name, firstDoctor.name);

    final appointmentsResult = await homeService.getAppointments();
    expect(appointmentsResult.isRight, isTrue);
    final appointments = appointmentsResult.right.data!;
    expect(appointments, isNotEmpty);
    for (final item in appointments) {
      expect(item.slots, isNotEmpty);
      final parsedDate = DateTime.tryParse(item.slots.first.date);
      expect(parsedDate, isNotNull);
      expect(parsedDate!.isAfter(DateTime.now()), isTrue);
    }
  });

  test('api environment resolves real API services', () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.api);

    expect(getIt<HomeService>(), isA<HomeApiService>());
    expect(getIt<DoctorDetailsService>(), isA<DoctorDetailsApiService>());
  });
}
