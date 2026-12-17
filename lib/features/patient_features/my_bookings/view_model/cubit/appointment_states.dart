import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';

abstract class AppointmentStates {}
class AppointmentInitial extends AppointmentStates{}
class AppointmentLoading extends AppointmentStates{}
class AppointmentSuccess extends AppointmentStates {
  final List<BookingModel> appointments;
  AppointmentSuccess(this.appointments);
}class AppointmentError extends AppointmentStates{
  final Failure failure;
  AppointmentError(this.failure);
}