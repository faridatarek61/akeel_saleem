import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';

abstract class EditAppointmentStates {}
class EditAppointmentInitial extends EditAppointmentStates{}
class EditAppointmentLoading extends EditAppointmentStates{}
class EditAppointmentSuccess extends EditAppointmentStates{
  final BookingModel appointment;
  EditAppointmentSuccess(this.appointment);
}
class EditAppointmentError extends EditAppointmentStates{
  final Failure failure;
  EditAppointmentError(this.failure);
}

