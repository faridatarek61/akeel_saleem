import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class DoctorRegisterService {
  Future<Either<Failure, bool>> register(AuthParameter params);

  Future<Either<Failure, bool>> verifyEmail(AuthParameter params);

  Future<Either<Failure, bool>> resendCode(AuthParameter params);
}


@Injectable(as: DoctorRegisterService, env: [AppDataEnv.api])
class DoctorRegisterApiService implements DoctorRegisterService {
  final DioClient dioClient;
  DoctorRegisterApiService(this.dioClient);

  @override
  Future<Either<Failure, bool>> register(AuthParameter params) =>
      handleFailure(() async {
        await dioClient.postData(
          url: ConstantApi.DoctorRegister,
          data: await params.toDoctorFormData(),
        );
        return true;
      });

  @override
  Future<Either<Failure, bool>> verifyEmail(AuthParameter params) =>
      handleFailure(() async {
        await dioClient.postData(
          url: ConstantApi.VerifyEmail,
          data: params.toMap(),
        );
        return true;
      });

  @override
  Future<Either<Failure, bool>> resendCode(AuthParameter params) =>
      handleFailure(() async {
        await dioClient.postData(
          url: ConstantApi.ResendEmailCode,
          data: params.toMap(),
        );
        return true;
      });
}