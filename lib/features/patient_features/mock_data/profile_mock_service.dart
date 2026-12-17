import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/service/profile_service.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

/// Mock implementation of [ProfileService] for testing the profile screen without an API.
@Injectable(as: ProfileService, env: [AppDataEnv.mock])
class ProfileMockService implements ProfileService {
  final PatientMockDataSource _data;

  ProfileMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 350));

    final storedUser = TokenStorage.user;
    if (storedUser != null) {
      _data.syncCurrentUser(storedUser);
      return Right(
        ApiResponse<UserModel>(
          status: 'Success',
          message: 'Mock profile loaded from session',
          data: storedUser,
        ),
      );
    }

    return Right(
      ApiResponse<UserModel>(
        status: 'Success',
        message: 'Mock profile loaded',
        data: _data.currentUser,
      ),
    );
  }
}
