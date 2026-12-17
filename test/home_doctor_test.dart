import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/data/injectable/injectable.config.dart';
import 'package:akel_saleem/features/doctor_features/doctor_nav_bar/view/screens/doctor_bottom_nav.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/screens/home_doctor_screen.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/appointment_patient_card.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/home_info_card.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_cubit.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_states.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/service/home_doctor_service.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/screens/patients_booking_screen.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/patient_booking_card.dart';
import 'package:akel_saleem/features/patient_features/mock_data/home_doctor_mock_service.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/view/widgets/bottom_nav_custom.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/routes/router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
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
      'navHome': 'الرئيسية',
      'navDoctors': 'الأطباء',
      'navMyBookings': 'حجوزاتي',
      'navProfile': 'حسابي',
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

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('mock environment resolves HomeDoctorMockService with full data',
      () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.mock);

    final service = getIt<HomeDoctorService>();
    final cubit = getIt<HomeDoctorCubit>();

    expect(service, isA<HomeDoctorMockService>());
    expect(cubit, isA<HomeDoctorCubit>());

    await cubit.getDoctorHomeData();
    expect(cubit.state, isA<HomeDoctorSuccess>());

    final data = (cubit.state as HomeDoctorSuccess).homeData;
    expect(data.doctorId, greaterThan(0));
    expect(data.doctorName, isNotEmpty);
    expect(data.doctorImage, isNotEmpty);
    expect(data.specialty, isNotEmpty);
    expect(data.newRequestsCount, greaterThan(0));
    expect(data.todayAppointmentsCount, greaterThan(0));
    expect(data.totalPatientsCount, greaterThan(0));
    expect(data.completedSessionsCount, greaterThan(0));
    expect(data.totalEarnings, greaterThan(0));
    expect(data.upcomingAppointment, isNotNull);
    expect(data.upcomingAppointment!.patientName, isNotEmpty);
    expect(data.newestBookings, isNotEmpty);

    await cubit.close();
  });

  test('api environment resolves HomeDoctorApiService', () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.api);

    expect(getIt<HomeDoctorService>(), isA<HomeDoctorApiService>());
    expect(getIt<HomeDoctorCubit>(), isA<HomeDoctorCubit>());
  });

  testWidgets('HomeDoctorScreen renders all mock stats, upcoming and newest bookings',
      (WidgetTester tester) async {
    EasyLocalization.logger.enableBuildModes = [];
    await getIt.reset();
    getIt.init(environment: AppDataEnv.mock);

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
            home: const HomeDoctorScreen(),
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();

    expect(find.text('د. أحمد سالم'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.byType(CircleAvatar),
      ),
      findsOneWidget,
    );
    expect(find.byType(AppointmentPatientCard), findsOneWidget);
    expect(find.byType(HomeInfoCard), findsNWidgets(4));
    expect(find.text('طلبات جديدة'), findsOneWidget);
    expect(find.text('مواعيد اليوم'), findsOneWidget);
    expect(find.text('إجمالي المرضى'), findsOneWidget);
    expect(find.text('الجلسات المكتملة'), findsOneWidget);
    expect(find.byType(PatientBookingCard), findsNWidgets(3));
  });

  testWidgets('bottomNavDoctorScreen route provides doctor cubits to all tabs',
      (WidgetTester tester) async {
    EasyLocalization.logger.enableBuildModes = [];
    await getIt.reset();
    getIt.init(environment: AppDataEnv.mock);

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
            onGenerateRoute: manageRoutes,
            initialRoute: AppRoutes.bottomNavDoctorScreen,
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();

    expect(find.byType(DoctorNavigation), findsOneWidget);
    expect(find.byType(HomeDoctorScreen), findsOneWidget);
    expect(find.text('د. أحمد سالم'), findsOneWidget);

    await tester.tap(
      find
          .descendant(
            of: find.byType(CustomBottomNavBar),
            matching: find.byType(GestureDetector),
          )
          .at(2),
    );
    await tester.pumpAndSettle();

    expect(find.byType(PatientsBookingScreen), findsOneWidget);
    expect(find.text('الحالية'), findsOneWidget);
    expect(find.text('السابقة'), findsOneWidget);
  });
}
