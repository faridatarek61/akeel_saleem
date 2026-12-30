import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';

enum DoctorDetailsStatus { loading, success, failure }

enum SlotsStatus { initial, loading, success, failure }

class DoctorDetailsState {
  final DoctorDetailsStatus status;
  final DoctorModel? doctor;
  final Failure? failure;
  final DateTime? selectedDate;
  final AppointmentModel? selectedSlot;
  final BookingType? selectedBookingType;

  final SlotsStatus slotsStatus;
  final Failure? slotsFailure;
  final List<AppointmentModel> slots;
  final int? slotDurationMinutes;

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
    this.slotsStatus = SlotsStatus.initial,
    this.slotsFailure,
    this.slots = const [],
    this.slotDurationMinutes,
    this.appointmentId,
    this.originalSlot,
    this.originalType,
  });

  bool get isEditing => appointmentId != null;

  bool isSlotBooked(AppointmentModel s) =>
      s.isBooked && !(originalSlot != null && s.isSameSlot(originalSlot!));

  Set<String> get availableDates {
    final doc = doctor;
    if (doc == null) return {};
    return doc.slots.where((s) => !isSlotBooked(s)).map((s) => s.date).toSet();
  }

  List<AppointmentModel> get slotsOfSelectedDate {
    final date = selectedDate;
    if (date == null) return [];

    final source = slots.isNotEmpty || slotsStatus == SlotsStatus.success
        ? slots
        : (doctor?.slots ?? const <AppointmentModel>[])
            .where((s) => s.date == date.apiDate)
            .toList();

    final list = List<AppointmentModel>.of(source);
    list.sort((a, b) => a.startTime.compareTo(b.startTime));
    return list;
  }

  bool get canBook => selectedSlot != null && selectedBookingType != null;

  bool get slotChanged =>
      selectedSlot != null &&
      (originalSlot == null || !selectedSlot!.isSameSlot(originalSlot!));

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
    SlotsStatus? slotsStatus,
    Failure? slotsFailure,
    List<AppointmentModel>? slots,
    int? slotDurationMinutes,
    bool clearDate = false,
    bool clearSlot = false,
    bool clearSlotsError = false,
  }) {
    return DoctorDetailsState(
      status: status ?? this.status,
      doctor: doctor ?? this.doctor,
      failure: failure ?? this.failure,
      selectedDate: clearDate ? null : (selectedDate ?? this.selectedDate),
      selectedSlot: clearSlot ? null : (selectedSlot ?? this.selectedSlot),
      selectedBookingType: selectedBookingType ?? this.selectedBookingType,
      slotsStatus: slotsStatus ?? this.slotsStatus,
      slotsFailure:
          clearSlotsError ? null : (slotsFailure ?? this.slotsFailure),
      slots: slots ?? this.slots,
      slotDurationMinutes: slotDurationMinutes ?? this.slotDurationMinutes,
      appointmentId: appointmentId,
      originalSlot: originalSlot,
      originalType: originalType,
    );
  }
}
