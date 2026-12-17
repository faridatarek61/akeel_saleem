import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/patient_features/auth/edit_profile/view_model/cubit/edit_profile_states.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileCubit extends Cubit<EditProfileState> {
  final AuthService authService;
  EditProfileCubit(this.authService) : super(EditProfileInitial());

  Future<void> editProfile({String? name, String? email,String? newPassword,String? phone}) async {
    emit(EditProfileLoading());

    final result = await authService.editProfile(
        AuthParameter.editProfile(email: email,name: name, newPassword: newPassword, phone: phone)
    );


    Failure? failure;
    ApiResponse<UserModel>? res;
    result.fold((f) => failure = f, (r) => res = r);

    if (failure != null) {
      safeEmit(EditProfileError(failure!.message));
      return;
    }

    final user = res!.data;
    if (user != null) {
      try {
        await TokenStorage.mergeUser(user);
      } catch (_) {

        safeEmit(EditProfileError('profileUpdateSaveLocalError'.tr()));
        return;
      }
    }


    safeEmit(EditProfileSuccess(res!.message ?? 'updateSuccess'.tr(), user));
  }
}