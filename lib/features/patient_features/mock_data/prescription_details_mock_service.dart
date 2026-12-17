
import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/service/prescription_details_service.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

/// Mock implementation of [PrescriptionDetailsService] for testing without an API.
@Injectable(as: PrescriptionDetailsService, env: [AppDataEnv.mock])
class PrescriptionDetailsMockService implements PrescriptionDetailsService {
  final PatientMockDataSource _data;

  PrescriptionDetailsMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<PrescriptionModel>>>
  getPrescriptionDetails(int id) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final prescription = _data.findPrescriptionById(id);

    if (prescription == null) {
      return const Left(UnknownFailure());
    }

    return Right(
      ApiResponse<PrescriptionModel>(
        status: 'Success',
        message: 'Mock prescription details loaded successfully',
        data: prescription,
      ),
    );
  }
}