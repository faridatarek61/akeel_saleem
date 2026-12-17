import 'package:akel_saleem/features/patient_features/home/view/widgets/Appointment_card.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_states.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class UpcomingAppointmentCard extends StatelessWidget {
  const UpcomingAppointmentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppointmentCubit, AppointmentStates>(
      builder: (context, state) {
        if (state is AppointmentLoading) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is! AppointmentSuccess) return const SizedBox.shrink();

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

        return AppointmentCard(appointment: upcoming.first);
      },
    );
  }
}