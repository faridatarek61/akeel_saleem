import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/user_home_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class HomeService {
  Future<Either<Failure, ApiResponse<UserHomeModel>>> getHomeData();
  Future<Either<Failure, ApiResponse<List<DoctorModel>>>> getTopDoctors();
  Future<Either<Failure, ApiResponse<List<BookingModel>>>> getAppointments();
  Future<Either<Failure, ApiResponse<List<DoctorModel>>>> getAllDoctors(int page);

}

@Injectable(as: HomeService, env: [AppDataEnv.api])
class HomeApiService implements HomeService {
  final DioClient dioClient;
  HomeApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<UserHomeModel>>> getHomeData() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.userHome);
        return ApiResponse<UserHomeModel>.fromJson(
          res.data,
          (json) => UserHomeModel.fromJson(json as Map<String, dynamic>),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<List<DoctorModel>>>> getTopDoctors() =>
      handleFailure(() async {
        final res = await dioClient.getData(
          url: ConstantApi.topDoctors,
          query: {'sort': 'top_rated'},
        );
        return ApiResponse<List<DoctorModel>>.fromJson(
          res.data,
          (json) => (json as List)
              .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      });
  @override
  Future<Either<Failure, ApiResponse<List<DoctorModel>>>> getAllDoctors(int page) =>
      handleFailure(() async {
        final res = await dioClient.getData(
          url: ConstantApi.allDoctors,
          query: {'sort': 'top_rated', 'page': page},
        );
        return ApiResponse<List<DoctorModel>>.fromJson(
          res.data,
              (json) => (json as List)
              .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      });
  @override
  Future<Either<Failure, ApiResponse<List<BookingModel>>>> getAppointments() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.appointments);
        return ApiResponse<List<BookingModel>>.fromJson(
          res.data,
          (json) => (json as List)
              .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      });
}
