import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/view_model/cubit/doctor_profile_states.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/view_model/service/doctor_profile_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorProfileCubit extends Cubit<DoctorProfileStates> {
  final DoctorProfileService doctorProfileService;

  DoctorProfileModel? _cachedProfile;

  DoctorProfileCubit(this.doctorProfileService)
      : super(const DoctorProfileInitial());

  DoctorProfileModel? get currentProfile => _cachedProfile;

  Future<void> getDoctorProfile() async {
    safeEmit(const DoctorProfileLoading());

    final result = await doctorProfileService.getDoctorProfile();
    result.fold(
      (failure) => safeEmit(DoctorProfileError(failure)),
      (response) {
        final profile = response.data;
        if (profile == null) {
          safeEmit(const DoctorProfileError(UnknownFailure()));
          return;
        }
        _cachedProfile = profile;
        safeEmit(DoctorProfileSuccess(profile));
      },
    );
  }

  void applyUpdatedProfile(DoctorProfileModel profile) {
    _cachedProfile = profile;
    safeEmit(DoctorProfileSuccess(profile));
  }

  void toggleNotifications(bool enabled) {
    final current = _cachedProfile;
    if (current == null) return;
    final updated = current.copyWith(notificationsEnabled: enabled);
    _cachedProfile = updated;
    safeEmit(DoctorProfileSuccess(updated));
  }
}
