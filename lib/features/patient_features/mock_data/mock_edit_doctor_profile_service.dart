
import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/service/edit_doctor_profile_service.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

import 'mock_doctor_profile_store.dart';

@Injectable(as: EditDoctorProfileService, env: [AppDataEnv.mock])
class MockEditDoctorProfileService implements EditDoctorProfileService {
  @override
  Future<Either<Failure, ApiResponse<DoctorProfileModel>>> updateDoctorProfile(
    AuthParameter params,
  ) async {
    await Future.delayed(MockDoctorProfileStore.delay);

    if (MockDoctorProfileStore.simulateError) {
      return const Left(UnknownFailure());
    }

    final current = MockDoctorProfileStore.profile;
    final updated = current.copyWith(
      fullName: params.name ?? current.fullName,
      specialization: params.specialization ?? current.specialization,
      workplace: params.clinic ?? current.workplace,
      sessionPrice:
          double.tryParse(params.consultationPrice ?? '') ?? current.sessionPrice,
      yearsOfExperience:
          int.tryParse(params.yearsOfExperience ?? '') ?? current.yearsOfExperience,
      licenseNumber: params.licenseNumber ?? current.licenseNumber,
      bio: params.bio ?? current.bio,
    );

    MockDoctorProfileStore.profile = updated;

    return Right(
      ApiResponse<DoctorProfileModel>(
        data: updated,
        message: 'تم تحديث الملف الشخصي بنجاح',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<DoctorDayAvailability>>>>
      updateDoctorAvailability(
    List<DoctorDayAvailability> availability,
  ) async {
    await Future.delayed(MockDoctorProfileStore.delay);

    if (MockDoctorProfileStore.simulateError) {
      return const Left(UnknownFailure());
    }

    MockDoctorProfileStore.profile =
        MockDoctorProfileStore.profile.copyWith(availability: availability);

    return Right(
      ApiResponse<List<DoctorDayAvailability>>(
        data: availability,
        message: 'تم حفظ المواعيد',
      ),
    );
  }
}
