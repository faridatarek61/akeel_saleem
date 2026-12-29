import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/cubit/edit_doctor_profile_states.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/service/edit_doctor_profile_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditDoctorProfileCubit extends Cubit<EditDoctorProfileStates> {
  final EditDoctorProfileService editDoctorProfileService;

  EditDoctorProfileCubit(this.editDoctorProfileService)
      : super(const EditDoctorProfileInitial());

  Future<void> updateDoctorProfile(AuthParameter params) async {
    safeEmit(const EditDoctorProfileLoading());

    final result = await editDoctorProfileService.updateDoctorProfile(params);
    result.fold(
      (failure) => safeEmit(EditDoctorProfileError(failure)),
      (response) => safeEmit(
        EditDoctorProfileSuccess(
          profile: response.data,
          message: response.message ?? 'doctorProfile.updateSuccess'.tr(),
        ),
      ),
    );
  }

  Future<void> updateDoctorAvailability(
    List<DoctorDayAvailability> availability,
  ) async {
    safeEmit(const DoctorAvailabilityLoading());

    final result =
        await editDoctorProfileService.updateDoctorAvailability(availability);
    result.fold(
      (failure) => safeEmit(DoctorAvailabilityError(failure)),
      (response) => safeEmit(
        DoctorAvailabilitySuccess(
          availability: response.data ?? availability,
          message: response.message ?? 'doctorProfile.availabilitySaved'.tr(),
        ),
      ),
    );
  }
}
