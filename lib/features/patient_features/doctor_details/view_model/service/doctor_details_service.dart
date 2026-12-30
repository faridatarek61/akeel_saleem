import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/doctor_slots_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class DoctorDetailsService {
  Future<Either<Failure, ApiResponse<DoctorModel>>> getDoctorDetails(int id);
  Future<Either<Failure, ApiResponse<DoctorSlotsModel>>> getDoctorSlots(
    int id,
    String date,
  );
}

@Injectable(as: DoctorDetailsService, env: [AppDataEnv.api])
class DoctorDetailsApiService implements DoctorDetailsService {
  final DioClient dioClient;
  DoctorDetailsApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<DoctorModel>>> getDoctorDetails(int id) =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.doctorDetails(id));
        return ApiResponse<DoctorModel>.fromJson(
          res.data,
          (json) => DoctorModel.fromJson(json as Map<String, dynamic>),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<DoctorSlotsModel>>> getDoctorSlots(
    int id,
    String date,
  ) =>
      handleFailure(() async {
        final res = await dioClient.getData(
          url: ConstantApi.doctorSlots(id),
          query: {'date': date},
        );
        return ApiResponse<DoctorSlotsModel>.fromJson(
          res.data,
          (json) => DoctorSlotsModel.fromJson(json as Map<String, dynamic>),
        );
      });
}