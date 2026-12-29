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

        final activeOrSoon = state.appointments.where((b) {
          final status = b.displayStatus;
          return status == AppointmentStatus.inProgress ||
              status == AppointmentStatus.startingSoon;
        }).toList()
          ..sort((a, b) {
            final aInProgress = a.displayStatus == AppointmentStatus.inProgress;
            final bInProgress = b.displayStatus == AppointmentStatus.inProgress;
            if (aInProgress != bInProgress) {
              return aInProgress ? -1 : 1;
            }
            final aTime = a.startDateTime;
            final bTime = b.startDateTime;
            if (aTime == null && bTime == null) return 0;
            if (aTime == null) return 1;
            if (bTime == null) return -1;
            return aTime.compareTo(bTime);
          });

        if (activeOrSoon.isEmpty) return const SizedBox.shrink();

        return AppointmentPatientCard(appointment: activeOrSoon.first);
      },
    );
  }
}