import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/data/injectable/injectable.config.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/newest_bookings_section.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/screens/patients_booking_screen.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/bookings_filter_header.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/patient_booking_card.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_states.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/service/patients_booking_service.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/paients_booking_mock_service.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    return {
      'myBookings': 'حجوزاتي',
      'currentBookings': 'الحالية',
      'previousBookings': 'السابقة',
      'allBookings': 'الكل',
      'noBookings': 'لا توجد حجوزات',
      'retry': 'اعاده المحاولة',
      'statusCompleted': 'مكتمل',
      'statusCancelled': 'ملغي',
      'statusNoShow': 'لم يحضر المريض',
      'statusInProgress': 'جاري الآن',
      'statusSoon': 'يبدو قريبا',
      'statusUpcoming': 'قادم',
      'booking_type': {'in_person': 'حضوري', 'online': 'أونلاين'},
      'am': 'ص',
      'pm': 'م',
      'days': {
        '1': 'الاثنين',
        '2': 'الثلاثاء',
        '3': 'الأربعاء',
        '4': 'الخميس',
        '5': 'الجمعة',
        '6': 'السبت',
        '7': 'الأحد',
      },
      'months': {
        '1': 'يناير',
        '2': 'فبراير',
        '3': 'مارس',
        '4': 'أبريل',
        '5': 'مايو',
        '6': 'يونيو',
        '7': 'يوليو',
        '8': 'أغسطس',
        '9': 'سبتمبر',
        '10': 'أكتوبر',
        '11': 'نوفمبر',
        '12': 'ديسمبر',
      },
    };
  }
}

class _FakePatientsBookingService implements PatientsBookingService {
  Either<Failure, ApiResponse<List<BookingModel>>> nextResult;
  int callCount = 0;

  _FakePatientsBookingService(this.nextResult);

  @override
  Future<Either<Failure, ApiResponse<List<BookingModel>>>>
      getDoctorAppointments() async {
    callCount++;
    return nextResult;
  }

  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> updateConsultationStatus({required int bookingId, required int patientId, required int doctorId, required bool isStart}) {
    // TODO: implement updateConsultationStatus
    throw UnimplementedError();
  }
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('mock environment resolves PatientsBookingMockService and cubit',
      () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.mock);

    final service = getIt<PatientsBookingService>();
    final cubit = getIt<PatientsBookingCubit>();

    expect(service, isA<PatientsBookingMockService>());
    expect(cubit, isA<PatientsBookingCubit>());

    await cubit.getDoctorAppointments();
    expect(cubit.state, isA<PatientsBookingSuccess>());

    final appointments = (cubit.state as PatientsBookingSuccess).appointments;
    expect(appointments, isNotEmpty);
    for (final booking in appointments) {
      expect(booking.patientId, greaterThan(0));
      expect(booking.patientName, isNotEmpty);
      expect(booking.patientImage, isNotEmpty);
    }
    await cubit.close();
  });

  test('api environment resolves PatientsBookingApiService', () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.api);

    expect(getIt<PatientsBookingService>(), isA<PatientsBookingApiService>());
    expect(getIt<PatientsBookingCubit>(), isA<PatientsBookingCubit>());
  });

  testWidgets('PatientsBookingScreen renders patient bookings and handles retry',
      (WidgetTester tester) async {
    EasyLocalization.logger.enableBuildModes = [];
    final service = _FakePatientsBookingService(
      const Left(NetworkFailure('No internet')),
    );
    final cubit = PatientsBookingCubit(service);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('ar')],
        path: 'assets/translation',
        fallbackLocale: const Locale('ar'),
        startLocale: const Locale('ar'),
        saveLocale: false,
        useOnlyLangCode: true,
        assetLoader: const _TestAssetLoader(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: BlocProvider.value(
              value: cubit,
              child: const PatientsBookingScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await cubit.getDoctorAppointments();
    await tester.pump();
    await tester.pump();

    expect(find.text('No internet'), findsOneWidget);

    service.nextResult = Right(
      ApiResponse<List<BookingModel>>(
        status: 'Success',
        data: [
          BookingModel(
            id: 1,
            doctorName: 'د. طبيب',
            patientId: 500,
            patientName: 'محمد أحمد',
            bookingType: 'online',
            status: AppointmentStatus.upcoming,
            slots: const [
              AppointmentModel(
                id: 10,
                date: '2026-12-20',
                startTime: '09:00',
                endTime: '09:30',
                isBooked: true,
              ),
            ],
          ),
        ],
      ),
    );

    await tester.tap(find.text('اعاده المحاولة'));
    await tester.pump();
    await tester.pump();

    expect(service.callCount, 2);
    expect(find.byType(PatientBookingCard), findsOneWidget);
    expect(find.text('محمد أحمد'), findsOneWidget);
    expect(find.text('أونلاين'), findsOneWidget);
    expect(find.text('د. طبيب'), findsNothing);

    await cubit.close();
  });

  testWidgets('NewestBookingsSection respects limit and renders cards',
      (WidgetTester tester) async {
    EasyLocalization.logger.enableBuildModes = [];
    final service = _FakePatientsBookingService(
      Right(
        ApiResponse<List<BookingModel>>(
          status: 'Success',
          data: [
            for (var i = 0; i < 4; i++)
              BookingModel(
                id: i + 1,
                doctorName: 'د. طبيب',
                patientId: 500 + i,
                patientName: 'مريض $i',
                bookingType: 'in_person',
                status: AppointmentStatus.upcoming,
                slots: const [
                  AppointmentModel(
                    id: 10,
                    date: '2026-12-20',
                    startTime: '09:00',
                    endTime: '09:30',
                    isBooked: true,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
    final cubit = PatientsBookingCubit(service);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('ar')],
        path: 'assets/translation',
        fallbackLocale: const Locale('ar'),
        startLocale: const Locale('ar'),
        saveLocale: false,
        useOnlyLangCode: true,
        assetLoader: const _TestAssetLoader(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: Scaffold(
              body: BlocProvider.value(
                value: cubit,
                child: const NewestBookingsSection(limit: 2),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await cubit.getDoctorAppointments();
    await tester.pump();
    await tester.pump();

    expect(find.byType(PatientBookingCard), findsNWidgets(2));
    expect(find.text('مريض 0'), findsOneWidget);
    expect(find.text('مريض 1'), findsOneWidget);
    expect(find.text('مريض 2'), findsNothing);

    await cubit.close();
  });

  testWidgets('PatientsBookingScreen filters by period and status chips',
      (WidgetTester tester) async {
    EasyLocalization.logger.enableBuildModes = [];
    final now = DateTime.now();
    final ongoingStart = now.subtract(const Duration(minutes: 10));
    final soonStart = now.add(const Duration(minutes: 10));
    String hhmm(DateTime d) =>
        '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    String apiDate(DateTime d) =>
        '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

    final service = _FakePatientsBookingService(
      Right(
        ApiResponse<List<BookingModel>>(
          status: 'Success',
          data: [
            BookingModel(
              id: 1,
              doctorName: 'د. طبيب',
              patientId: 501,
              patientName: 'مريض جاري',
              bookingType: 'online',
              status: AppointmentStatus.upcoming,
              slots: [
                AppointmentModel(
                  id: 1,
                  date: apiDate(ongoingStart),
                  startTime: hhmm(ongoingStart),
                  endTime: hhmm(ongoingStart.add(const Duration(minutes: 30))),
                  isBooked: true,
                ),
              ],
            ),
            BookingModel(
              id: 2,
              doctorName: 'د. طبيب',
              patientId: 502,
              patientName: 'مريض قريبا',
              bookingType: 'in_person',
              status: AppointmentStatus.upcoming,
              slots: [
                AppointmentModel(
                  id: 2,
                  date: apiDate(soonStart),
                  startTime: hhmm(soonStart),
                  endTime: hhmm(soonStart.add(const Duration(minutes: 30))),
                  isBooked: true,
                ),
              ],
            ),
            BookingModel(
              id: 3,
              doctorName: 'د. طبيب',
              patientId: 503,
              patientName: 'مريض قادم',
              bookingType: 'online',
              status: AppointmentStatus.upcoming,
              slots: [
                AppointmentModel(
                  id: 3,
                  date: apiDate(now.add(const Duration(days: 2))),
                  startTime: '10:00',
                  endTime: '10:30',
                  isBooked: true,
                ),
              ],
            ),
            BookingModel(
              id: 4,
              doctorName: 'د. طبيب',
              patientId: 504,
              patientName: 'مريض مكتمل',
              bookingType: 'online',
              status: AppointmentStatus.completed,
              slots: [
                AppointmentModel(
                  id: 4,
                  date: apiDate(now.subtract(const Duration(days: 1))),
                  startTime: '10:00',
                  endTime: '10:30',
                  isBooked: true,
                ),
              ],
            ),
            BookingModel(
              id: 5,
              doctorName: 'د. طبيب',
              patientId: 505,
              patientName: 'مريض ملغي',
              bookingType: 'in_person',
              status: AppointmentStatus.cancelled,
              slots: [
                AppointmentModel(
                  id: 5,
                  date: apiDate(now.subtract(const Duration(days: 3))),
                  startTime: '12:00',
                  endTime: '12:30',
                  isBooked: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
    final cubit = PatientsBookingCubit(service);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('ar')],
        path: 'assets/translation',
        fallbackLocale: const Locale('ar'),
        startLocale: const Locale('ar'),
        saveLocale: false,
        useOnlyLangCode: true,
        assetLoader: const _TestAssetLoader(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: BlocProvider.value(
              value: cubit,
              child: const PatientsBookingScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await cubit.getDoctorAppointments();
    await tester.pump();
    await tester.pump();

    // Default tab is الحالية + الكل -> current bookings (inProgress, startingSoon, upcoming)
    expect(find.text('مريض جاري'), findsOneWidget);
    expect(find.text('مريض قريبا'), findsOneWidget);
    expect(find.text('مريض مكتمل'), findsNothing);
    await tester.scrollUntilVisible(
      find.text('مريض قادم'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('مريض قادم'), findsOneWidget);

    // Filter by جاري الآن
    await tester.tap(
      find.descendant(
        of: find.byType(BookingsFilterHeader),
        matching: find.text('جاري الآن'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PatientBookingCard), findsOneWidget);
    expect(find.text('مريض جاري'), findsOneWidget);

    // Filter by قادم
    await tester.tap(
      find.descendant(
        of: find.byType(BookingsFilterHeader),
        matching: find.text('قادم'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PatientBookingCard), findsOneWidget);
    expect(find.text('مريض قادم'), findsOneWidget);

    // Switch to السابقة -> resets to الكل (2 previous bookings)
    await tester.tap(
      find.descendant(
        of: find.byType(BookingsFilterHeader),
        matching: find.text('السابقة'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PatientBookingCard), findsNWidgets(2));
    expect(find.text('مريض مكتمل'), findsOneWidget);
    expect(find.text('مريض ملغي'), findsOneWidget);

    // Filter by ملغي
    await tester.tap(
      find.descendant(
        of: find.byType(BookingsFilterHeader),
        matching: find.text('ملغي'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PatientBookingCard), findsOneWidget);
    expect(find.text('مريض ملغي'), findsOneWidget);

    // Filter by لم يحضر المريض -> empty message, filter header stays visible
    await tester.tap(
      find.descendant(
        of: find.byType(BookingsFilterHeader),
        matching: find.text('لم يحضر المريض'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PatientBookingCard), findsNothing);
    expect(find.text('لا توجد حجوزات'), findsOneWidget);
    expect(find.text('الكل'), findsOneWidget);

    await cubit.close();
  });
}
