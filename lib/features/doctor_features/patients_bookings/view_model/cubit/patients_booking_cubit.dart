import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_states.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/service/patients_booking_service.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class PatientsBookingCubit extends Cubit<PatientsBookingStates> {
  final PatientsBookingService patientsBookingService;
  PatientsBookingCubit(this.patientsBookingService)
      : super(PatientsBookingInitial());

  Future<void> getDoctorAppointments() async {
    safeEmit(PatientsBookingLoading());

    final result = await patientsBookingService.getDoctorAppointments();

    result.fold(
      (failure) => safeEmit(PatientsBookingError(failure)),
      (response) => safeEmit(PatientsBookingSuccess(response.data ?? [])),
    );
  }

  bool get hasActiveConsultation {
    final current = state;
    if (current is! PatientsBookingSuccess) return false;
    return current.appointments.any(
      (b) => b.displayStatus == AppointmentStatus.inProgress,
    );
  }

  Future<void> toggleConsultation(
    BookingModel booking, {
    required bool isStart,
  }) async {
    final result = await patientsBookingService.updateConsultationStatus(
      bookingId: booking.id,
      patientId: booking.patientId,
      doctorId: booking.doctorId,
      isStart: isStart,
    );

    result.fold(
      (failure) => safeEmit(PatientsBookingError(failure)),
      (response) {
        final updated = response.data;
        final currentState = state;
        if (updated != null && currentState is PatientsBookingSuccess) {
          final updatedList = currentState.appointments
              .map((b) => b.id == updated.id ? updated : b)
              .toList();
          safeEmit(PatientsBookingSuccess(updatedList));
        } else {
          getDoctorAppointments();
        }
      },
    );
  }
}
