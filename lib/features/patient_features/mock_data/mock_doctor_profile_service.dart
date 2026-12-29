import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/view_model/service/doctor_profile_service.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

import 'mock_doctor_profile_store.dart';

@Injectable(as: DoctorProfileService, env: [AppDataEnv.mock])
class MockDoctorProfileService implements DoctorProfileService {
  @override
  Future<Either<Failure, ApiResponse<DoctorProfileModel>>>
      getDoctorProfile() async {
    await Future.delayed(MockDoctorProfileStore.delay);

    if (MockDoctorProfileStore.simulateError) {
      return const Left(UnknownFailure());
    }

    return Right(
      ApiResponse<DoctorProfileModel>(
        data: MockDoctorProfileStore.profile,
        message: 'success',
      ),
    );
  }
}
