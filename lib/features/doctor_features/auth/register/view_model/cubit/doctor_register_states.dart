import 'package:akel_saleem/core/hanell_error/faileur.dart';

abstract class DoctorRegisterStates {}

class DoctorRegisterInitial extends DoctorRegisterStates {}

class DoctorRegisterLoading extends DoctorRegisterStates {}

class DoctorRegisterSuccess extends DoctorRegisterStates {}

class DoctorEmailVerified extends DoctorRegisterStates {}

class DoctorCodeResent extends DoctorRegisterStates {}

class DoctorRegisterError extends DoctorRegisterStates {
  final Failure failure;
  DoctorRegisterError(this.failure);
}