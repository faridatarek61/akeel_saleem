
import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class PatientDetailsService {
  Future<Either<Failure, ApiResponse<PatientDetailsModel>>> getPatientDetails(
      int id,);
}


@Injectable(as: PatientDetailsService, env: [AppDataEnv.api])
class PatientDetailsApiService implements PatientDetailsService {
  final DioClient dioClient;
  PatientDetailsApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<PatientDetailsModel>>> getPatientDetails(
      int id,
      ) =>
      handleFailure(() async {

        final res = await dioClient.getData(
          url: ConstantApi.PatientDetails(id),
        );
        return ApiResponse<PatientDetailsModel>.fromJson(
          res.data,
              (json) => PatientDetailsModel.fromJson(json as Map<String, dynamic>),
        );
      });
}
