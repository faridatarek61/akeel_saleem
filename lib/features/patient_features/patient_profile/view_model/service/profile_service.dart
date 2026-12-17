import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class ProfileService {
  Future<Either<Failure, ApiResponse<UserModel>>> getProfile();
}

@Injectable(as: ProfileService, env: [AppDataEnv.api])
class ProfileApiService implements ProfileService {
  final DioClient dioClient;
  ProfileApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> getProfile() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.profile);
        return ApiResponse<UserModel>.fromJson(
          res.data,
          (json) => UserModel.fromJson(json as Map<String, dynamic>),
        );
      });
}
