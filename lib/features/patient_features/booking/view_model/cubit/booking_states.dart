import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';

abstract class BookingStates {}

class BookingInitial extends BookingStates {}

class BookingLoading extends BookingStates {}

class BookingSuccess extends BookingStates {
  final ApiResponse<BookingModel> response;
  BookingSuccess(this.response);
}

class BookingError extends BookingStates {
  final Failure failure;
  BookingError(this.failure);
}
