import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/service/patient_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PatientDetailsService, env: [AppDataEnv.mock])
class PatientDetailsMockService implements PatientDetailsService {
  final PatientMockDataSource _data;

  PatientDetailsMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<PatientDetailsModel>>> getPatientDetails(
    int id,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final patient = _data.findPatientDetailsById(id);
    if (patient == null) {
      return const Left(UnknownFailure());
    }

    return Right(
      ApiResponse<PatientDetailsModel>(
        status: 'Success',
        message: 'Mock patient details loaded successfully',
        data: patient,
      ),
    );
  }
}
