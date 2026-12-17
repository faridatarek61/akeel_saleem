import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class MedicalPrescriptionService {
  Future<Either<Failure, ApiResponse<List<PrescriptionModel>>>> getPrescriptions();
}

@Injectable(as: MedicalPrescriptionService, env: [AppDataEnv.api])
class MedicalPrescriptionApiService implements MedicalPrescriptionService {
  final DioClient dioClient;
  MedicalPrescriptionApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<List<PrescriptionModel>>>> getPrescriptions() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.prescriptions);
        return ApiResponse<List<PrescriptionModel>>.fromJson(
          res.data,
              (json) => (json as List)
              .map((e) => PrescriptionModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      });
}