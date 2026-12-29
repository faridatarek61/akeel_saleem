import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class DoctorProfileService {
  Future<Either<Failure, ApiResponse<DoctorProfileModel>>> getDoctorProfile();
}

@Injectable(as: DoctorProfileService, env: [AppDataEnv.api])
class DoctorProfileApiService implements DoctorProfileService {
  final DioClient dioClient;

  DoctorProfileApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<DoctorProfileModel>>> getDoctorProfile() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.doctorProfile);
        return ApiResponse<DoctorProfileModel>.fromJson(
          res.data,
          (json) => DoctorProfileModel.fromJson(json as Map<String, dynamic>),
        );
      });
}
