import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/model/availability_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';


abstract class AvailabilityService {
  Future<Either<Failure, ApiResponse<DayAvailability>>> getDay(String date);

  Future<Either<Failure, ApiResponse<Object?>>> saveHours({
    required String date,
    required String from,
    required String to,
  });
}

@Injectable(as: AvailabilityService, env: [AppDataEnv.api])
class AvailabilityApiService implements AvailabilityService {
  final DioClient dioClient;

  AvailabilityApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<DayAvailability>>> getDay(String date) =>
      handleFailure(() async {
        final res = await dioClient.getData(
          url: '${ConstantApi.doctorAvailability}?date=$date',
        );
        return ApiResponse<DayAvailability>.fromJson(
          res.data,
              (json) => DayAvailability.fromJson(json as Map<String, dynamic>),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<Object?>>> saveHours({
    required String date,
    required String from,
    required String to,
  }) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.doctorWorkingHours,
          data: {'date': date, 'from': from, 'to': to},
        );
        return ApiResponse<Object?>.fromJson(res.data, (json) => json);
      });
}