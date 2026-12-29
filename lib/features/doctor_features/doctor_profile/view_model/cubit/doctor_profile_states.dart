import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:equatable/equatable.dart';

abstract class DoctorProfileStates extends Equatable {
  const DoctorProfileStates();

  @override
  List<Object?> get props => [];
}

class DoctorProfileInitial extends DoctorProfileStates {
  const DoctorProfileInitial();
}

class DoctorProfileLoading extends DoctorProfileStates {
  const DoctorProfileLoading();
}

class DoctorProfileSuccess extends DoctorProfileStates {
  final DoctorProfileModel profile;

  const DoctorProfileSuccess(this.profile);

  @override
  List<Object?> get props => [profile];
}

class DoctorProfileError extends DoctorProfileStates {
  final Failure failure;

  const DoctorProfileError(this.failure);

  @override
  List<Object?> get props => [failure];
}
