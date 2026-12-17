import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';

abstract class PatientsBookingStates {}
class PatientsBookingInitial extends PatientsBookingStates{}
class PatientsBookingLoading extends PatientsBookingStates{}
class PatientsBookingSuccess extends PatientsBookingStates {
  final List<BookingModel> appointments;
  PatientsBookingSuccess(this.appointments);}
class PatientsBookingError extends PatientsBookingStates{
  final Failure failure;
  PatientsBookingError(this.failure);
}