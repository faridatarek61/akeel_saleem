import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_cubit.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_status_badge.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentCard extends StatelessWidget {
  final BookingModel appointment;

  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final start = appointment.startDateTime;
    final slot = appointment.firstSlot;

    final dateText = (start != null && slot != null)
        ? '${start.fullLabel(context)} - ${formatSlotTime(context, slot.startTime)}'
        : '';

    return GestureDetector(
      onTap: () async {
        final deleted = await Navigator.pushNamed(
          context,
          AppRoutes.bookingDetailsScreen,
          arguments: appointment.id,
        );
        if (deleted == true && context.mounted) {
          try {
            context.read<HomeCubit>().getHomeData();
          } catch (_) {}
          try {
            context.read<AppointmentCubit>().getAppointments();
          } catch (_) {}
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ColorManager.whiteFF,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: appointment.doctorImage.isNotEmpty
                      ? NetworkImage(appointment.doctorImage)
                      : null,
                  child: appointment.doctorImage.isEmpty
                      ? const Icon(Icons.person)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appointment.doctorName,
                        style: AppTextStyles.font16W700black1A(),
                      ),
                      Text(
                        appointment.specialty,
                        style: AppTextStyles.font16W500gray66(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                StatusBadge.fromStatus(appointment.displayStatus),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                const Icon(Icons.calendar_month, size: 20),
                const SizedBox(width: 8),
                Expanded(child: Text(dateText)),
                CircleAvatar(
                  backgroundColor: ColorManager.binkF8,
                  child: Icon(
                    Icons.arrow_forward_outlined,
                    color: ColorManager.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
