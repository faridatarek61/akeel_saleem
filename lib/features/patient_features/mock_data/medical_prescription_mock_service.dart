import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/service/medical_prescription_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';
/// Mock implementation of [MedicalPrescriptionService] for testing prescription features without an API.
@Injectable(as: MedicalPrescriptionService, env: [AppDataEnv.mock])
class MedicalPrescriptionMockService implements MedicalPrescriptionService {
  final PatientMockDataSource _data;

  MedicalPrescriptionMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<List<PrescriptionModel>>>>
  getPrescriptions() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<List<PrescriptionModel>>(
        status: 'Success',
        message: 'Mock prescriptions loaded successfully',
        data: _data.prescriptions,
      ),
    );
  }
}