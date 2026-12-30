import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/screens/register_screen.dart';
import 'package:akel_saleem/features/doctor_features/doctor_nav_bar/view/screens/doctor_bottom_nav.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/screens/home_doctor_screen.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/screens/patients_booking_screen.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/screens/create_account_screen.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_cubit.dart';
import 'package:akel_saleem/features/patient_features/auth/edit_profile/view/screens/edit_profile_screen.dart';
import 'package:akel_saleem/features/patient_features/auth/edit_profile/view_model/cubit/edit_profile_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/screens/booking_details_screen.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view_model/cubit/booking_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/doctor_args.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view/screens/doctor_details_screen.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/edit_appointment/view_model/cubit/edit_appointment_cubit.dart';

import 'package:akel_saleem/features/patient_features/home/view/screens/home_screen.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_cubit.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view/screens/medical_prescriptions_screen.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/cubit/medical_prescription_cubit.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view/screens/my_bookings_screen.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart';
import 'package:akel_saleem/features/patient_features/patient_nav_bar/view/screens/patient_nav_bar_screen.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/screens/profile_screen.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view/screens/prescription_details_screeen.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/cubit/prescription_details_cubit.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/screens/change_password_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/screens/forget_password_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/screens/send_code_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_cubit.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view/screens/login_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view_model/cubit/login_cubit.dart';
import 'package:akel_saleem/features/shared_features/auth/on_boarding/view/screens/on_boarding_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/on_boarding/view/screens/splash_screen.dart';
import 'package:akel_saleem/features/shared_features/chat/view/screens/chat_screen.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/routes/route_not_found.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


Route manageRoutes(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.LogosplashScreen:
      return MaterialPageRoute(builder: (context) => const LogosplashScreen());
    case AppRoutes.OnBoardingScreen:
      return MaterialPageRoute(builder: (context) => const OnboardingScreen());
    case AppRoutes.DoctorRegisterScreen:
      return MaterialPageRoute(builder: (context) => const DoctorRegisterScreen());

    case AppRoutes.EditProfileScreen:
      return MaterialPageRoute(builder: (context) => BlocProvider(
          create: (_) => getIt<EditProfileCubit>(),
          child: const EditProfileScreen()));
    case AppRoutes.prescriptionScreen:
      return MaterialPageRoute(builder: (context) => BlocProvider(
          create: (_) => getIt<MedicalPrescriptionCubit>()..getPrescriptions(),
          child: const MedicalPrescriptionsScreen()));
      case AppRoutes.LoginScreen:
      return MaterialPageRoute(builder: (context) => BlocProvider(
          create: (_) => getIt<LoginCubit>(),
          child: const LoginScreen()));
    case AppRoutes.ProfileScreen:
      return MaterialPageRoute(
        builder: (context) => const ProfileScreen(),
      );
    case AppRoutes.ForgetpasswordScreen:
      return MaterialPageRoute(
        builder: (context) => BlocProvider(
            create: (_) => getIt<ForgotPasswordCubit>(),
            child: const ForgetPasswordScreen()),
      );
    case AppRoutes.DoctorDetailsScreen:
      final raw = settings.arguments;
      final args = raw is DoctorDetailsArgs
          ? raw
          : DoctorDetailsArgs.book(raw as int);

      return MaterialPageRoute(
        settings: settings,
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => getIt<DoctorDetailsCubit>()..load(args)),
            if (args.isEditing)
              BlocProvider(create: (_) => getIt<EditBookingCubit>()),
          ],
          child: const DoctorDetailsScreen(),
        ),
      );

    case AppRoutes.bookingDetailsScreen:
      final bookingId = settings.arguments as int;
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => BlocProvider(
          create: (_) => getIt<BookingDetailsCubit>()..load(bookingId),
          child: const BookingDetailsScreen(),
        ),
      );
    case AppRoutes.PrescriptionDetailscreen:
      final prescriptionId = settings.arguments as int;
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => BlocProvider(
          create: (_) => getIt<PrescriptionDetailsCubit>()..getPrescriptionDetails(prescriptionId),
          child: PrescriptionDetailsScreen(prescriptionId: prescriptionId,),
        ),
      );
    case AppRoutes.SendCodeScreen:
      return MaterialPageRoute(
        builder: (context) => const SendCodeScreen(email: ''),
      );
    case AppRoutes.bottomNavDoctorScreen:
      return MaterialPageRoute(
        builder: (context) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => getIt<HomeDoctorCubit>()
                ..getDoctorHomeData(),
            ),
            BlocProvider(
              create: (context) => getIt<PatientsBookingCubit>()
                ..getDoctorAppointments(),
            ),
          ],
          child: const DoctorNavigation(),
        ),
      );


    case AppRoutes.bottomNavPatientScreen:
      return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => getIt<HomeCubit>()..getHomeData(),
              ),
              BlocProvider(
                create: (context) => getIt<AppointmentCubit>()
                  ..getAppointments(),
              ),
            ],
            child: const PatientNavigation(),
          ));

    case AppRoutes.MyBookingsScreen:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<AppointmentCubit>()..getAppointments(),
          child: const MyBookingsScreen(),
        ),
      );



    case AppRoutes.PatientsBookingScreen:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<PatientsBookingCubit>()..getDoctorAppointments(),
          child: const PatientsBookingScreen(),
        ),
      );
    case AppRoutes.HomeDoctorScreen:
      return MaterialPageRoute(
        builder: (_) => const HomeDoctorScreen(),
      );
    case AppRoutes.ChangePasswordScreen:
      return MaterialPageRoute(
        builder: (context) => ChangePasswordScreen(email: '', code: ''),
      );
    case AppRoutes.HomeScreen:
      return MaterialPageRoute(
          builder: (context) => BlocProvider(
                create: (_) => getIt<HomeCubit>()..getHomeData(),
                child: const HomeScreen(),
              ));


    case AppRoutes.CreateAccountScreen:
      return MaterialPageRoute(builder: (context) => BlocProvider(
          create: (_) => getIt<CreateAccountCubit>(),
          child: const CreateAccountScreen()));
    case AppRoutes.ChatScreen:
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (context) => ChatScreen(
          chatId: args?['chatId'] as String? ?? '',
          myUid: args?['myUid'] as String?,
          otherUid: args?['otherUid'] as String?,
          otherName: args?['otherName'] as String? ?? 'chat'.tr(),
          otherFcmToken: args?['otherFcmToken'] as String?,
          otherAvatarUrl: args?['otherAvatarUrl'] as String?,
        ),
      );

    default:
      return MaterialPageRoute(builder: (context) => const RouteNotFound());
  }
}
