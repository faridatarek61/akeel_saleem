import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/appointment_patient_card.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_states.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpcomingPatientsAppointment extends StatelessWidget {
  const UpcomingPatientsAppointment({super.key});

  @override
  Widget build(BuildContext context) {
    PatientsBookingCubit? cubit;
    try {
      cubit = BlocProvider.of<PatientsBookingCubit>(context, listen: false);
    } catch (_) {
      return const SizedBox.shrink();
    }

    return BlocBuilder<PatientsBookingCubit, PatientsBookingStates>(
      bloc: cubit,
      builder: (context, state) {
        if (state is PatientsBookingLoading) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is! PatientsBookingSuccess) return const SizedBox.shrink();

        final now = DateTime.now();

        final upcoming = state.appointments.where((b) {
          final slot = b.firstSlot;
          if (slot == null) return false;

          if (b.status != AppointmentStatus.upcoming) return false;

          final start = slot.startDateTime;
          final end = slot.endDateTime ?? start;

          return start != null && end != null && end.isAfter(now);
        }).toList()
          ..sort((a, b) => a.startDateTime!.compareTo(b.startDateTime!));

        if (upcoming.isEmpty) return const SizedBox.shrink();

        return AppointmentPatientCard(appointment: upcoming.first);
      },
    );
  }
}