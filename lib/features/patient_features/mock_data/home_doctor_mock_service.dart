import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/model/doctor_home_model.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/service/home_doctor_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

/// Mock implementation of [HomeDoctorService] for testing doctor home without an API.
@Injectable(as: HomeDoctorService, env: [AppDataEnv.mock])
class HomeDoctorMockService implements HomeDoctorService {
  final PatientMockDataSource _data;

  HomeDoctorMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<DoctorHomeModel>>>
  getDoctorHomeData() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<DoctorHomeModel>(
        status: 'Success',
        message: 'Mock doctor home data loaded successfully',
        data: _data.buildDoctorHomeData(),
      ),
    );
  }
}
