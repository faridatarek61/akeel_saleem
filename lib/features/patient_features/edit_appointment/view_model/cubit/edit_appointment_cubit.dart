import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/booking/view_model/service/booking_service.dart';
import 'package:akel_saleem/features/patient_features/edit_appointment/view_model/cubit/edit_appointment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class EditBookingCubit extends Cubit<EditAppointmentStates> {
  final BookingService bookingService;
  EditBookingCubit(this.bookingService) : super(EditAppointmentInitial());

  Future<void> editAppointment({
    required int slotId,
    required String date,
    required String slot,
    required String bookingType,
  }) async {
    safeEmit(EditAppointmentLoading());

    final result = await bookingService.editAppointment(
      slotId: slotId,
      date: date,
      slot: slot,
      bookingType: bookingType,
    );

    result.fold(
          (failure) => safeEmit(EditAppointmentError(failure)),
          (response) {
        final booking = response.data;
        if (booking == null) {
          safeEmit(EditAppointmentError(const UnknownFailure()));
          return;
        }
        safeEmit(EditAppointmentSuccess(booking));
      },
    );
  }
}