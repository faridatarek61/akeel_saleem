import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';


abstract class EditDoctorProfileService {
  Future<Either<Failure, ApiResponse<DoctorProfileModel>>> updateDoctorProfile(
      AuthParameter params,
  );

  Future<Either<Failure, ApiResponse<List<DoctorDayAvailability>>>>
      updateDoctorAvailability(
    List<DoctorDayAvailability> availability,
  );
}

@Injectable(as: EditDoctorProfileService, env: [AppDataEnv.api])
class EditDoctorProfileApiService implements EditDoctorProfileService {
  final DioClient dioClient;

  EditDoctorProfileApiService(this.dioClient);

  Future<Either<Failure, ApiResponse<DoctorProfileModel>>> updateDoctorProfile(
      AuthParameter params,
      ) =>
      handleFailure(() async {
        final res = await dioClient.putData(
          url: ConstantApi.editDoctorProfile,
          data: await params.toDoctorProfileFormData(),
        );
        return ApiResponse<DoctorProfileModel>.fromJson(
          res.data,
              (json) => DoctorProfileModel.fromJson(json as Map<String, dynamic>),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<List<DoctorDayAvailability>>>>
      updateDoctorAvailability(
    List<DoctorDayAvailability> availability,
  ) =>
          handleFailure(() async {
            final res = await dioClient.putData(
              url: ConstantApi.doctorAvailability,
              data: {
                'availability': availability.map((d) => d.toJson()).toList(),
              },
            );
            return ApiResponse<List<DoctorDayAvailability>>.fromJson(
              res.data,
              (json) => (json as List? ?? [])
                  .map(
                    (e) => DoctorDayAvailability.fromJson(
                      e as Map<String, dynamic>,
                    ),
                  )
                  .toList(),
            );
          });
}
