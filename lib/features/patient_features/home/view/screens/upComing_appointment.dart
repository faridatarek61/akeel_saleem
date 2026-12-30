import 'package:akel_saleem/features/patient_features/home/view/widgets/Appointment_card.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_cubit.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpcomingAppointmentCard extends StatelessWidget {
  const UpcomingAppointmentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        if (state is! HomeSuccess) return const SizedBox.shrink();

        final nextAppointment = state.homeData.nextAppointment;
        if (nextAppointment == null) return const SizedBox.shrink();

        return AppointmentCard(appointment: nextAppointment);
      },
    );
  }
}