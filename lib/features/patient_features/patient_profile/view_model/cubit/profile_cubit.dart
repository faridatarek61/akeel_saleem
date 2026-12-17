import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/cubit/profile_states.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/service/profile_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final ProfileService profileService;

  ProfileCubit(this.profileService) : super(const ProfileState());

  Future<void> loadProfile() async {
    if (state.user == null) {
      safeEmit(state.copyWith(status: ProfileStatus.loading, clearFailure: true));
    }

    final result = await profileService.getProfile();
    result.fold(
      (failure) => safeEmit(
        state.copyWith(status: ProfileStatus.failure, failure: failure),
      ),
      (response) {
        final user = response.data;
        if (user == null) {
          safeEmit(
            state.copyWith(
              status: ProfileStatus.failure,
              failure: const UnknownFailure(),
            ),
          );
          return;
        }
        safeEmit(
          state.copyWith(
            status: ProfileStatus.success,
            user: user,
            clearFailure: true,
          ),
        );
      },
    );
  }
}
