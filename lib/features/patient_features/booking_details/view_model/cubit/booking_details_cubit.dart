import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/booking/view_model/service/booking_service.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view_model/cubit/booking_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';


@injectable
class BookingDetailsCubit extends Cubit<BookingDetailsState> {
  final BookingService bookingService;
  BookingDetailsCubit(this.bookingService) : super(const BookingDetailsState());

  int? _id;

  Future<void> load(int id) async {
    _id = id;
    safeEmit(const BookingDetailsState());

    try {
      final result = await bookingService.getBookingDetails(id);

      result.fold(
            (failure) => safeEmit(state.copyWith(
          status: BookingDetailsStatus.failure,
          failure: failure,
        )),
            (response) {
          final booking = response.data;
          if (booking == null) {
            safeEmit(state.copyWith(
              status: BookingDetailsStatus.failure,
              failure: const UnknownFailure(),
            ));
            return;
          }
          safeEmit(state.copyWith(
            status: BookingDetailsStatus.success,
            booking: booking,
          ));
        },
      );
    } catch (_) {
      safeEmit(state.copyWith(
        status: BookingDetailsStatus.failure,
        failure: const UnknownFailure(),
      ));
    }
  }

  void retry() {
    final id = _id;
    if (id != null) load(id);
  }

  Future<void> deleteBooking() async {
    final id = _id;
    if (id == null || state.isDeleting) return;

    safeEmit(state.copyWith(isDeleting: true, clearDeleteFailure: true));

    try {
      final result = await bookingService.cancelBooking(id);

      result.fold(
            (failure) => safeEmit(
              state.copyWith(isDeleting: false, deleteFailure: failure),
            ),
            (_) => safeEmit(state.copyWith(isDeleting: false, isDeleted: true)),
      );
    } catch (_) {
      safeEmit(state.copyWith(
        isDeleting: false,
        deleteFailure: const UnknownFailure(),
      ));
    }
  }
}