import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:equatable/equatable.dart';

abstract class EditDoctorProfileStates extends Equatable {
  const EditDoctorProfileStates();

  @override
  List<Object?> get props => [];
}

class EditDoctorProfileInitial extends EditDoctorProfileStates {
  const EditDoctorProfileInitial();
}

class EditDoctorProfileLoading extends EditDoctorProfileStates {
  const EditDoctorProfileLoading();
}

class EditDoctorProfileSuccess extends EditDoctorProfileStates {
  final DoctorProfileModel? profile;
  final String message;

  const EditDoctorProfileSuccess({
    required this.message,
    this.profile,
  });

  @override
  List<Object?> get props => [profile, message];
}

class EditDoctorProfileError extends EditDoctorProfileStates {
  final Failure failure;

  const EditDoctorProfileError(this.failure);

  @override
  List<Object?> get props => [failure];
}

class DoctorAvailabilityLoading extends EditDoctorProfileStates {
  const DoctorAvailabilityLoading();
}

class DoctorAvailabilitySuccess extends EditDoctorProfileStates {
  final List<DoctorDayAvailability> availability;
  final String message;

  const DoctorAvailabilitySuccess({
    required this.availability,
    required this.message,
  });

  @override
  List<Object?> get props => [availability, message];
}

class DoctorAvailabilityError extends EditDoctorProfileStates {
  final Failure failure;

  const DoctorAvailabilityError(this.failure);

  @override
  List<Object?> get props => [failure];
}
