// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:akel_saleem/core/data/dio_client.dart' as _i947;
import 'package:akel_saleem/core/data/injectable/injectable.dart' as _i357;
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/cubit/doctor_register_cubit.dart'
    as _i251;
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/service/doctor_register_service.dart'
    as _i624;
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_cubit.dart'
    as _i908;
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/service/availability_service.dart'
    as _i252;
import 'package:akel_saleem/features/doctor_features/doctor_profile/view_model/cubit/doctor_profile_cubit.dart'
    as _i345;
import 'package:akel_saleem/features/doctor_features/doctor_profile/view_model/service/doctor_profile_service.dart'
    as _i450;
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/cubit/edit_doctor_profile_cubit.dart'
    as _i379;
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/service/edit_doctor_profile_service.dart'
    as _i204;
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_cubit.dart'
    as _i112;
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/service/home_doctor_service.dart'
    as _i214;
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/cubit/patient_details_cubit.dart'
    as _i887;
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/service/patient_service.dart'
    as _i295;
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart'
    as _i467;
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/service/patients_booking_service.dart'
    as _i749;
import 'package:akel_saleem/features/patient_features/assesments/view_model/cubit/assessment_cubit.dart'
    as _i609;
import 'package:akel_saleem/features/patient_features/assesments/view_model/service/assessment_service.dart'
    as _i343;
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_cubit.dart'
    as _i319;
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/otp_account_cubit.dart'
    as _i309;
import 'package:akel_saleem/features/patient_features/auth/edit_profile/view_model/cubit/edit_profile_cubit.dart'
    as _i254;
import 'package:akel_saleem/features/patient_features/booking/view_model/cubit/booking_cubit.dart'
    as _i170;
import 'package:akel_saleem/features/patient_features/booking/view_model/service/booking_service.dart'
    as _i36;
import 'package:akel_saleem/features/patient_features/booking_details/view_model/cubit/booking_details_cubit.dart'
    as _i41;
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_cubit.dart'
    as _i971;
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/service/doctor_details_service.dart'
    as _i46;
import 'package:akel_saleem/features/patient_features/edit_appointment/view_model/cubit/edit_appointment_cubit.dart'
    as _i369;
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_cubit.dart'
    as _i401;
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/top_doctors_cubit/top_doctor_cubit.dart'
    as _i870;
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart'
    as _i102;
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/cubit/medical_prescription_cubit.dart'
    as _i478;
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/service/medical_prescription_service.dart'
    as _i164;
import 'package:akel_saleem/features/patient_features/mock_data/assessment_service.dart'
    as _i509;
import 'package:akel_saleem/features/patient_features/mock_data/auth_mock_service.dart'
    as _i1054;
import 'package:akel_saleem/features/patient_features/mock_data/availability_mock_service.dart'
    as _i641;
import 'package:akel_saleem/features/patient_features/mock_data/booking_mock_service.dart'
    as _i599;
import 'package:akel_saleem/features/patient_features/mock_data/doctor_details_mock_service.dart'
    as _i754;
import 'package:akel_saleem/features/patient_features/mock_data/doctor_register_mock_service.dart'
    as _i652;
import 'package:akel_saleem/features/patient_features/mock_data/home_doctor_mock_service.dart'
    as _i1067;
import 'package:akel_saleem/features/patient_features/mock_data/medical_prescription_mock_service.dart'
    as _i809;
import 'package:akel_saleem/features/patient_features/mock_data/mock_doctor_profile_service.dart'
    as _i588;
import 'package:akel_saleem/features/patient_features/mock_data/mock_edit_doctor_profile_service.dart'
    as _i258;
import 'package:akel_saleem/features/patient_features/mock_data/paients_booking_mock_service.dart'
    as _i1000;
import 'package:akel_saleem/features/patient_features/mock_data/patient_details_mock_service.dart'
    as _i40;
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart'
    as _i850;
import 'package:akel_saleem/features/patient_features/mock_data/prescription_details_mock_service.dart'
    as _i456;
import 'package:akel_saleem/features/patient_features/mock_data/profile_mock_service.dart'
    as _i271;
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart'
    as _i1017;
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/cubit/profile_cubit.dart'
    as _i171;
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/service/profile_service.dart'
    as _i10;
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/cubit/prescription_details_cubit.dart'
    as _i594;
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/service/prescription_details_service.dart'
    as _i84;
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart'
    as _i907;
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_cubit.dart'
    as _i300;
import 'package:akel_saleem/features/shared_features/auth/login/view_model/cubit/login_cubit.dart'
    as _i512;
import 'package:akel_saleem/features/shared_features/chat/model/chat_firebase_data_source.dart'
    as _i858;
import 'package:akel_saleem/features/shared_features/chat/model/chat_remote_data_source.dart'
    as _i312;
import 'package:akel_saleem/features/shared_features/chat/model/chat_repository.dart'
    as _i435;
import 'package:akel_saleem/features/shared_features/chat/model/chat_repository_impl.dart'
    as _i604;
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_cubit.dart'
    as _i878;
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

const String _mock = 'mock';
const String _api = 'api';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.auth);
    gh.factory<_i450.DoctorProfileService>(
      () => _i588.MockDoctorProfileService(),
      registerFor: {_mock},
    );
    gh.factory<_i204.EditDoctorProfileService>(
      () => _i258.MockEditDoctorProfileService(),
      registerFor: {_mock},
    );
    gh.factory<_i624.DoctorRegisterService>(
      () => _i652.DoctorRegisterMockService(),
      registerFor: {_mock},
    );
    gh.factory<_i947.DioClient>(() => _i947.DioClient(gh<_i361.Dio>()));
    gh.factory<_i252.AvailabilityService>(
      () => _i252.AvailabilityApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.lazySingleton<_i343.AssessmentService>(
      () => _i509.AssessmentMockService(),
      registerFor: {_mock},
    );
    gh.factory<_i10.ProfileService>(
      () => _i10.ProfileApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i252.AvailabilityService>(
      () => _i641.AvailabilityMockService(),
      registerFor: {_mock},
    );
    gh.factory<_i343.AssessmentService>(
      () => _i343.AssessmentApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.lazySingleton<_i850.PatientMockDataSource>(
      () => _i850.PatientMockDataSource(),
      registerFor: {_mock},
    );
    gh.factory<_i46.DoctorDetailsService>(
      () => _i754.DoctorDetailsMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.lazySingleton<_i312.ChatRemoteDataSource>(
      () => _i858.ChatFirebaseDataSource(
        gh<_i974.FirebaseFirestore>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i609.AssessmentCubit>(
      () => _i609.AssessmentCubit(gh<_i343.AssessmentService>()),
    );
    gh.factory<_i36.BookingService>(
      () => _i36.BookingApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i164.MedicalPrescriptionService>(
      () => _i164.MedicalPrescriptionApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i624.DoctorRegisterService>(
      () => _i624.DoctorRegisterApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i84.PrescriptionDetailsService>(
      () => _i456.PrescriptionDetailsMockService(
        gh<_i850.PatientMockDataSource>(),
      ),
      registerFor: {_mock},
    );
    gh.factory<_i295.PatientDetailsService>(
      () => _i295.PatientDetailsApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i907.AuthService>(
      () => _i1054.AuthMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.factory<_i749.PatientsBookingService>(
      () => _i749.PatientsBookingApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i295.PatientDetailsService>(
      () => _i40.PatientDetailsMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.factory<_i84.PrescriptionDetailsService>(
      () => _i84.PrescriptionDetailsApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i450.DoctorProfileService>(
      () => _i450.DoctorProfileApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i251.DoctorRegisterCubit>(
      () => _i251.DoctorRegisterCubit(gh<_i624.DoctorRegisterService>()),
    );
    gh.factory<_i36.BookingService>(
      () => _i599.BookingMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.factory<_i214.HomeDoctorService>(
      () => _i214.HomeDoctorApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i908.AvailabilityCubit>(
      () => _i908.AvailabilityCubit(gh<_i252.AvailabilityService>()),
    );
    gh.factory<_i46.DoctorDetailsService>(
      () => _i46.DoctorDetailsApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i907.AuthService>(
      () => _i907.AuthApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i214.HomeDoctorService>(
      () => _i1067.HomeDoctorMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.factory<_i204.EditDoctorProfileService>(
      () => _i204.EditDoctorProfileApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i749.PatientsBookingService>(
      () =>
          _i1000.PatientsBookingMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.factory<_i102.HomeService>(
      () => _i102.HomeApiService(gh<_i947.DioClient>()),
      registerFor: {_api},
    );
    gh.factory<_i164.MedicalPrescriptionService>(
      () => _i809.MedicalPrescriptionMockService(
        gh<_i850.PatientMockDataSource>(),
      ),
      registerFor: {_mock},
    );
    gh.factory<_i10.ProfileService>(
      () => _i271.ProfileMockService(gh<_i850.PatientMockDataSource>()),
      registerFor: {_mock},
    );
    gh.factory<_i379.EditDoctorProfileCubit>(
      () => _i379.EditDoctorProfileCubit(gh<_i204.EditDoctorProfileService>()),
    );
    gh.factory<_i594.PrescriptionDetailsCubit>(
      () =>
          _i594.PrescriptionDetailsCubit(gh<_i84.PrescriptionDetailsService>()),
    );
    gh.factory<_i319.CreateAccountCubit>(
      () => _i319.CreateAccountCubit(gh<_i907.AuthService>()),
    );
    gh.factory<_i309.VerifyAccountCubit>(
      () => _i309.VerifyAccountCubit(gh<_i907.AuthService>()),
    );
    gh.factory<_i254.EditProfileCubit>(
      () => _i254.EditProfileCubit(gh<_i907.AuthService>()),
    );
    gh.factory<_i300.ForgotPasswordCubit>(
      () => _i300.ForgotPasswordCubit(gh<_i907.AuthService>()),
    );
    gh.factory<_i512.LoginCubit>(
      () => _i512.LoginCubit(gh<_i907.AuthService>()),
    );
    gh.factory<_i971.DoctorDetailsCubit>(
      () => _i971.DoctorDetailsCubit(gh<_i46.DoctorDetailsService>()),
    );
    gh.lazySingleton<_i435.ChatRepository>(
      () => _i604.ChatRepositoryImpl(gh<_i312.ChatRemoteDataSource>()),
    );
    gh.factory<_i345.DoctorProfileCubit>(
      () => _i345.DoctorProfileCubit(gh<_i450.DoctorProfileService>()),
    );
    gh.factory<_i467.PatientsBookingCubit>(
      () => _i467.PatientsBookingCubit(gh<_i749.PatientsBookingService>()),
    );
    gh.factory<_i401.HomeCubit>(() => _i401.HomeCubit(gh<_i102.HomeService>()));
    gh.factory<_i870.TopDoctorsCubit>(
      () => _i870.TopDoctorsCubit(gh<_i102.HomeService>()),
    );
    gh.factory<_i1017.AppointmentCubit>(
      () => _i1017.AppointmentCubit(gh<_i102.HomeService>()),
    );
    gh.factory<_i887.PatientDetailsCubit>(
      () => _i887.PatientDetailsCubit(gh<_i295.PatientDetailsService>()),
    );
    gh.factory<_i170.BookingCubit>(
      () => _i170.BookingCubit(gh<_i36.BookingService>()),
    );
    gh.factory<_i41.BookingDetailsCubit>(
      () => _i41.BookingDetailsCubit(gh<_i36.BookingService>()),
    );
    gh.factory<_i369.EditBookingCubit>(
      () => _i369.EditBookingCubit(gh<_i36.BookingService>()),
    );
    gh.factory<_i112.HomeDoctorCubit>(
      () => _i112.HomeDoctorCubit(gh<_i214.HomeDoctorService>()),
    );
    gh.factory<_i478.MedicalPrescriptionCubit>(
      () => _i478.MedicalPrescriptionCubit(
        gh<_i164.MedicalPrescriptionService>(),
      ),
    );
    gh.factory<_i171.ProfileCubit>(
      () => _i171.ProfileCubit(gh<_i10.ProfileService>()),
    );
    gh.factory<_i878.ChatCubit>(
      () => _i878.ChatCubit(gh<_i435.ChatRepository>()),
    );
    return this;
  }
}

class _$DioModule extends _i357.DioModule {}

class _$FirebaseModule extends _i357.FirebaseModule {}
