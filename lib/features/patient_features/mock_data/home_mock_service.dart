import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

/// Mock implementation of [HomeService] for testing patient features without an API.
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';

import 'package:injectable/injectable.dart';
// + import لـ Failure و ApiResponse و HomeService و PatientMockDataSource (حسب مساراتك)

/// Mock implementation of [HomeService] for testing the home screen without an API.
@Injectable(as: HomeService, env: [AppDataEnv.mock])
class HomeMockService implements HomeService {
  final PatientMockDataSource _data;
  HomeMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<List<DoctorModel>>>> getTopDoctors() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<List<DoctorModel>>(
        status: 'Success',
        message: 'Mock doctors',
        data: _data.doctors,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<BookingModel>>>> getAppointments() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<List<BookingModel>>(
        status: 'Success',
        message: 'Mock appointments',
        data: _data.appointments,
      ),
    );
  }
}