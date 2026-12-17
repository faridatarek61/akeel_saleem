import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
enum DoctorDetailsStatus { loading, success, failure }

class DoctorDetailsState {
  final DoctorDetailsStatus status;
  final DoctorModel? doctor;
  final Failure? failure;
  final DateTime? selectedDate;
  final AppointmentModel? selectedSlot;
  final BookingType? selectedBookingType;


  final int? appointmentId;
  final AppointmentModel? originalSlot;
  final BookingType? originalType;

  const DoctorDetailsState({
    this.status = DoctorDetailsStatus.loading,
    this.doctor,
    this.failure,
    this.selectedDate,
    this.selectedSlot,
    this.selectedBookingType,
    this.appointmentId,
    this.originalSlot,
    this.originalType,
  });

  bool get isEditing => appointmentId != null;


  bool isSlotBooked(AppointmentModel s) =>
      s.isBooked && s.id != originalSlot?.id;

  Set<String> get availableDates {
    final doc = doctor;
    if (doc == null) return {};
    return doc.slots.where((s) => !isSlotBooked(s)).map((s) => s.date).toSet();
  }

  List<AppointmentModel> get slotsOfSelectedDate {
    final date = selectedDate;
    final doc = doctor;
    if (date == null || doc == null) return [];

    final list = doc.slots.where((s) => s.date == date.apiDate).toList();
    list.sort((a, b) => a.startTime.compareTo(b.startTime));
    return list;
  }

  bool get canBook => selectedSlot != null && selectedBookingType != null;

  bool get slotChanged => selectedSlot?.id != originalSlot?.id;
  bool get typeChanged => selectedBookingType != originalType;


  bool get hasChanges => isEditing && (slotChanged || typeChanged);

  bool get canSubmit => canBook && (!isEditing || hasChanges);

  DoctorDetailsState copyWith({
    DoctorDetailsStatus? status,
    DoctorModel? doctor,
    Failure? failure,
    DateTime? selectedDate,
    AppointmentModel? selectedSlot,
    BookingType? selectedBookingType,
    bool clearDate = false,
    bool clearSlot = false,
  }) {
    return DoctorDetailsState(
      status: status ?? this.status,
      doctor: doctor ?? this.doctor,
      failure: failure ?? this.failure,
      selectedDate: clearDate ? null : (selectedDate ?? this.selectedDate),
      selectedSlot: clearSlot ? null : (selectedSlot ?? this.selectedSlot),
      selectedBookingType: selectedBookingType ?? this.selectedBookingType,
      appointmentId: appointmentId,
      originalSlot: originalSlot,
      originalType: originalType,
    );
  }
}