import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class PrescriptionDetailsService {
  Future<Either<Failure, ApiResponse<PrescriptionModel>>>
  getPrescriptionDetails(int id);
}

@Injectable(as: PrescriptionDetailsService, env: [AppDataEnv.api])
class PrescriptionDetailsApiService implements PrescriptionDetailsService {
  final DioClient dioClient;
  PrescriptionDetailsApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<PrescriptionModel>>>
  getPrescriptionDetails(int id) => handleFailure(() async {
    final res = await dioClient.getData(
      url: ConstantApi.PrescriptionDetails(id),
    );
    return ApiResponse<PrescriptionModel>.fromJson(
      res.data,
          (json) =>
          PrescriptionModel.fromJson(json as Map<String, dynamic>),
    );
  });
}

