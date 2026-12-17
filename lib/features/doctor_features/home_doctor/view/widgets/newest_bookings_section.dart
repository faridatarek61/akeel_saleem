import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/patient_booking_card.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewestBookingsSection extends StatelessWidget {
  final int? limit;

  const NewestBookingsSection({super.key, this.limit = 3});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientsBookingCubit, PatientsBookingStates>(
      builder: (context, state) {
        if (state is PatientsBookingLoading) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is PatientsBookingError) {
          return FailureView(
            failure: state.failure,
            onRetry: () => context.read<PatientsBookingCubit>().getDoctorAppointments(),
          );
        }

        if (state is PatientsBookingSuccess) {
          if (state.appointments.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text(context.tr('noBookings'))),
            );
          }

          final appointments = limit == null
              ? state.appointments
              : state.appointments.take(limit! < 0 ? 0 : limit!);

          return Column(
            children: appointments
                .map(
                  (appointment) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: PatientBookingCard(appointment: appointment),
                  ),
                )
                .toList(),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}