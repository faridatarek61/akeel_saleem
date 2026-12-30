import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/data/injectable/injectable.config.dart';
import 'package:akel_saleem/features/patient_features/mock_data/auth_mock_service.dart';
import 'package:akel_saleem/features/patient_features/mock_data/profile_mock_service.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/service/profile_service.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('mock environment resolves AuthMockService and ProfileMockService', () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.mock);

    final authService = getIt<AuthService>();
    final profileService = getIt<ProfileService>();

    expect(authService, isA<AuthMockService>());
    expect(profileService, isA<ProfileMockService>());

    final initialProfile = await profileService.getProfile();
    expect(initialProfile.isRight, isTrue);
    expect(initialProfile.right.data, isNotNull);
    expect(initialProfile.right.data!.fullName, isNotEmpty);
    expect(initialProfile.right.data!.email, isNotEmpty);

    final loginResult = await authService.login(
      const AuthParameter.login(
        email: 'patient@akelsaleem.com',
        password: 'password123',
      ),
    );
    expect(loginResult.isRight, isTrue);
    expect(loginResult.right.data?.token, isNotEmpty);
    expect(loginResult.right.data?.user?.email, 'patient@akelsaleem.com');

    final editResult = await authService.editProfile(
      const AuthParameter.editProfile(
        name: 'أحمد محمد',
        phone: '+966500000000',
      ),
    );
    expect(editResult.isRight, isTrue);
    expect(editResult.right.data?.fullName, 'أحمد محمد');
    expect(editResult.right.data?.phone, '+966500000000');

    final updatedProfile = await profileService.getProfile();
    expect(updatedProfile.isRight, isTrue);
    expect(updatedProfile.right.data?.fullName, 'أحمد محمد');
    expect(updatedProfile.right.data?.email, 'patient@akelsaleem.com');

 /*   final createResult = await authService.createAccount(
      const AuthParameter.createAccount(
        email: 'newuser@akelsaleem.com',
        newPassword: 'secret123',
        name: 'سارة علي',
        gender: 'female',
        phone: '+966511111111',
      ),
    );
    expect(createResult.isRight, isTrue);
    expect(createResult.right.data?.fullName, 'سارة علي');*/

    final wrongPassword = await authService.login(
      const AuthParameter.login(
        email: 'newuser@akelsaleem.com',
        password: 'wrong_password',
      ),
    );
    expect(wrongPassword.isLeft, isTrue);

    final validNewLogin = await authService.login(
      const AuthParameter.login(
        email: 'newuser@akelsaleem.com',
        password: 'secret123',
      ),
    );
    expect(validNewLogin.isRight, isTrue);
    expect(validNewLogin.right.data?.user?.fullName, 'سارة علي');
  });

  test('api environment resolves AuthApiService and ProfileApiService', () async {
    await getIt.reset();
    getIt.init(environment: AppDataEnv.api);

    expect(getIt<AuthService>(), isA<AuthApiService>());
    expect(getIt<ProfileService>(), isA<ProfileApiService>());
  });
}
