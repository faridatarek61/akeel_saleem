import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';

enum BookingDetailsStatus { loading, success, failure }

class BookingDetailsState {
  final BookingDetailsStatus status;
  final BookingModel? booking;
  final Failure? failure;

  final bool isDeleting;
  final bool isDeleted;
  final Failure? deleteFailure;

  const BookingDetailsState({
    this.status = BookingDetailsStatus.loading,
    this.booking,
    this.failure,
    this.isDeleting = false,
    this.isDeleted = false,
    this.deleteFailure,
  });

  BookingDetailsState copyWith({
    BookingDetailsStatus? status,
    BookingModel? booking,
    Failure? failure,
    bool? isDeleting,
    bool? isDeleted,
    Failure? deleteFailure,
    bool clearDeleteFailure = false,
  }) {
    return BookingDetailsState(
      status: status ?? this.status,
      booking: booking ?? this.booking,
      failure: failure ?? this.failure,
      isDeleting: isDeleting ?? this.isDeleting,
      isDeleted: isDeleted ?? this.isDeleted,
      deleteFailure:
      clearDeleteFailure ? null : (deleteFailure ?? this.deleteFailure),
    );
  }
}