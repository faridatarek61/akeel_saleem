
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';

abstract class EditProfileState {}

class EditProfileInitial extends EditProfileState {}

class EditProfileLoading extends EditProfileState {}

class EditProfileSuccess extends EditProfileState {
  final String message;
  final UserModel? user;
  EditProfileSuccess(this.message, this.user);
}

class EditProfileError extends EditProfileState {
  final String message;
  EditProfileError(this.message);
}