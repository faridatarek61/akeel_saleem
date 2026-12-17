import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';

enum ProfileStatus { loading, success, failure }

class ProfileState {
  final ProfileStatus status;
  final UserModel? user;
  final Failure? failure;

  const ProfileState({
    this.status = ProfileStatus.loading,
    this.user,
    this.failure,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    UserModel? user,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      user: user ?? this.user,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}
