
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/booking/view_model/cubit/booking_states.dart';
import 'package:akel_saleem/features/patient_features/booking/view_model/service/booking_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';


@injectable
class BookingCubit extends Cubit<BookingStates> {
  final BookingService bookingService;

  BookingCubit(this.bookingService) : super(BookingInitial());

  Future<void> booking({
    required int doctorId,
    required String startsAt,
    required String visitType,
    String? couponCode,
    String? reason,
  }) async {
    safeEmit(BookingLoading());

    final result = await bookingService.book(
      doctorId: doctorId,
      startsAt: startsAt,
      visitType: visitType,
      couponCode: couponCode,
      reason: reason,
    );

    result.fold(
      (failure) => safeEmit(BookingError(failure)),
      (response) => safeEmit(BookingSuccess(response)),
    );
  }
}
