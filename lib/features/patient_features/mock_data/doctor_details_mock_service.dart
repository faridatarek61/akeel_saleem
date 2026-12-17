import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/service/doctor_details_service.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

/// Mock implementation of [DoctorDetailsService] for testing patient features without an API.
@Injectable(as: DoctorDetailsService, env: [AppDataEnv.mock])
class DoctorDetailsMockService implements DoctorDetailsService {
  final PatientMockDataSource _mockDataSource;

  DoctorDetailsMockService(this._mockDataSource);

  @override
  Future<Either<Failure, ApiResponse<DoctorModel>>> getDoctorDetails(
    int id,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final doctor = _mockDataSource.findDoctorById(id) ??
        (_mockDataSource.doctors.isNotEmpty
            ? _mockDataSource.doctors.first
            : null);

    if (doctor == null) {
      return const Left(UnknownFailure());
    }

    return Right(
      ApiResponse<DoctorModel>(
        status: 'Success',
        message: 'Mock doctor details loaded',
        data: doctor,
      ),
    );
  }
}
