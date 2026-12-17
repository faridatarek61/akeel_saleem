import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/doctor_args.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_states.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/service/doctor_details_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorDetailsCubit extends Cubit<DoctorDetailsState> {
  final DoctorDetailsService doctorDetailsService;
  DoctorDetailsCubit(this.doctorDetailsService) : super(const DoctorDetailsState());

  DoctorDetailsArgs? _args;

  Future<void> load(DoctorDetailsArgs args) async {
    _args = args;

    emit(DoctorDetailsState(
      appointmentId: args.appointmentId,
      originalSlot: args.currentSlot,
      originalType: args.currentBookingType,
    ));

    final result = await doctorDetailsService.getDoctorDetails(args.doctorId);
    if (isClosed) return;

    result.fold(
          (failure) => emit(state.copyWith(
        status: DoctorDetailsStatus.failure,
        failure: failure,
      )),
          (response) {
        final doctor = response.data;
        if (doctor == null) {
          emit(state.copyWith(
            status: DoctorDetailsStatus.failure,
            failure: const UnknownFailure(),
          ));
          return;
        }

        // في التعديل: اليوم والموعد والنوع يتحددوا من القيم القديمة
        final start = args.currentSlot?.startDateTime;

        emit(state.copyWith(
          status: DoctorDetailsStatus.success,
          doctor: doctor,
          selectedDate:
          start == null ? null : DateTime(start.year, start.month, start.day),
          selectedSlot: args.currentSlot,
          selectedBookingType: args.isEditing
              ? args.currentBookingType
              : (doctor.bookingTypes.length == 1
              ? doctor.bookingTypes.first
              : null),
        ));
      },
    );
  }

  void retry() {
    final args = _args;
    if (args != null) load(args);
  }

  void selectDate(DateTime date) =>
      emit(state.copyWith(selectedDate: date, clearSlot: true));

  void clearDate() => emit(state.copyWith(clearDate: true, clearSlot: true));

  void selectSlot(AppointmentModel slot) {
    if (state.isSlotBooked(slot)) return;
    emit(state.copyWith(selectedSlot: slot));
  }

  void selectBookingType(BookingType type) =>
      emit(state.copyWith(selectedBookingType: type));
}
