import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';

class DoctorDetailsArgs {
  final int doctorId;
  final int? appointmentId;
  final AppointmentModel? currentSlot;
  final BookingType? currentBookingType;


  const DoctorDetailsArgs.book(this.doctorId)
      : appointmentId = null,
        currentSlot = null,
        currentBookingType = null;


  const DoctorDetailsArgs.edit({
    required this.doctorId,
    required int appointmentId,
    required AppointmentModel currentSlot,
    required BookingType currentBookingType,
  })  : appointmentId = appointmentId,
        currentSlot = currentSlot,
        currentBookingType = currentBookingType;

  bool get isEditing => appointmentId != null;
}