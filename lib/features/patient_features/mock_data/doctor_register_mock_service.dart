
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/service/doctor_register_service.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

import '../../../core/data/injectable/injectable.dart';

@Injectable(as: DoctorRegisterService, env: [AppDataEnv.mock])
class DoctorRegisterMockService implements DoctorRegisterService {
  @override
  Future<Either<Failure, bool>> register(AuthParameter params) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return const Right(true);
  }

  @override
  Future<Either<Failure, bool>> verifyEmail(AuthParameter params) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (params.code != '1234') return const Left(UnknownFailure());
    return const Right(true);
  }

  @override
  Future<Either<Failure, bool>> resendCode(AuthParameter params) async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const Right(true);
  }
}
