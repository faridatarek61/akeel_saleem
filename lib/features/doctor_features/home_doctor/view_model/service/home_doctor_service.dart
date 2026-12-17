import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/model/doctor_home_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class HomeDoctorService {
  Future<Either<Failure, ApiResponse<DoctorHomeModel>>> getDoctorHomeData();
}

@Injectable(as: HomeDoctorService, env: [AppDataEnv.api])
class HomeDoctorApiService implements HomeDoctorService {
  final DioClient dioClient;

  HomeDoctorApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<DoctorHomeModel>>> getDoctorHomeData() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.doctorHome);
        return ApiResponse<DoctorHomeModel>.fromJson(
          res.data,
          (json) => DoctorHomeModel.fromJson(json as Map<String, dynamic>),
        );
      });
}
