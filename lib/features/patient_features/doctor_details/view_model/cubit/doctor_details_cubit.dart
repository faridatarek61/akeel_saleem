import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/doctor_args.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_states.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/service/doctor_details_service.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorDetailsCubit extends Cubit<DoctorDetailsState> {
  final DoctorDetailsService doctorDetailsService;
  DoctorDetailsCubit(this.doctorDetailsService)
      : super(const DoctorDetailsState());

  DoctorDetailsArgs? _args;

  Future<void> load(DoctorDetailsArgs args) async {
    _args = args;

    safeEmit(DoctorDetailsState(
      appointmentId: args.appointmentId,
      originalSlot: args.currentSlot,
      originalType: args.currentBookingType,
    ));

    final result = await doctorDetailsService.getDoctorDetails(args.doctorId);
    if (isClosed) return;

    result.fold(
      (failure) => safeEmit(state.copyWith(
        status: DoctorDetailsStatus.failure,
        failure: failure,
      )),
      (response) {
        final doctor = response.data;
        if (doctor == null) {
          safeEmit(state.copyWith(
            status: DoctorDetailsStatus.failure,
            failure: const UnknownFailure(),
          ));
          return;
        }

        final start = args.currentSlot?.startDateTime;
        final initialDate =
            start == null ? null : DateTime(start.year, start.month, start.day);

        safeEmit(state.copyWith(
          status: DoctorDetailsStatus.success,
          doctor: doctor,
          selectedDate: initialDate,
          selectedSlot: args.currentSlot,
          selectedBookingType: args.isEditing
              ? args.currentBookingType
              : (doctor.bookingTypes.length == 1
                  ? doctor.bookingTypes.first
                  : null),
        ));

        if (initialDate != null) {
          fetchSlotsForSelectedDate();
        }
      },
    );
  }

  void retry() {
    final args = _args;
    if (args != null) load(args);
  }

  Future<void> selectDate(DateTime date) async {
    safeEmit(state.copyWith(
      selectedDate: date,
      clearSlot: true,
      slotsStatus: SlotsStatus.loading,
      clearSlotsError: true,
      slots: const [],
    ));
    await fetchSlotsForSelectedDate();
  }

  Future<void> fetchSlotsForSelectedDate() async {
    final doctorId = state.doctor?.id ?? _args?.doctorId;
    final date = state.selectedDate;
    if (doctorId == null || date == null) return;

    final requestedDate = date.apiDate;
    safeEmit(state.copyWith(
      slotsStatus: SlotsStatus.loading,
      clearSlotsError: true,
    ));

    final result =
        await doctorDetailsService.getDoctorSlots(doctorId, requestedDate);
    if (isClosed || state.selectedDate?.apiDate != requestedDate) return;

    result.fold(
      (failure) => safeEmit(state.copyWith(
        slotsStatus: SlotsStatus.failure,
        slotsFailure: failure,
      )),
      (response) => safeEmit(state.copyWith(
        slotsStatus: SlotsStatus.success,
        slots: response.data?.slots ?? const [],
        slotDurationMinutes: response.data?.durationMinutes,
      )),
    );
  }

  void clearDate() => safeEmit(state.copyWith(
        clearDate: true,
        clearSlot: true,
        slotsStatus: SlotsStatus.initial,
        clearSlotsError: true,
        slots: const [],
      ));

  void selectSlot(AppointmentModel slot) {
    if (state.isSlotBooked(slot)) return;
    safeEmit(state.copyWith(selectedSlot: slot));
  }

  void selectBookingType(BookingType type) =>
      safeEmit(state.copyWith(selectedBookingType: type));
}
