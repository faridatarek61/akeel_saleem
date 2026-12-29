import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/model/availability_model.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/service/availability_service.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AvailabilityService, env: [AppDataEnv.mock])
class AvailabilityMockService implements AvailabilityService {
  // static عشان البيانات متتمسحش لما تقفلي الشاشة
  static final Map<String, ({String from, String to})> _hours = {};

  @override
  Future<Either<Failure, ApiResponse<DayAvailability>>> getDay(
      String date,
      ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final saved = _hours[date];

    return Right(
      ApiResponse<DayAvailability>.fromJson(
        {
          'message': 'success',
          'data': {
            'from': saved?.from,
            'to': saved?.to,
            'slots': <dynamic>[],
          },
        },
            (json) => DayAvailability.fromJson(json as Map<String, dynamic>),
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<Object?>>> saveHours({
    required String date,
    required String from,
    required String to,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _hours[date] = (from: from, to: to);

    return Right(
      ApiResponse<Object?>.fromJson(
        {'message': 'success', 'data': null},
            (json) => json,
      ),
    );
  }
}