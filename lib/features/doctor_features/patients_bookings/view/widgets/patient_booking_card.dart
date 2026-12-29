import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/screens/patient_details_screen.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/screens/booking_details_screen.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_status_badge.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientBookingCard extends StatelessWidget {
  final BookingModel appointment;

  const PatientBookingCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final start = appointment.startDateTime;
    final slot = appointment.firstSlot;

    final dateText = (start != null && slot != null)
        ? '${start.fullLabel(context)} - ${formatSlotTime(context, slot.startTime)}'
        : '';

    final imageUrl = appointment.patientImage.trim();
    final hasImage = imageUrl.isNotEmpty;
    final displayName = appointment.patientName.trim().isNotEmpty
        ? appointment.patientName
        : appointment.doctorName;
    final subtitle = appointment.bookingType.trim().isNotEmpty
        ? BookingType.fromValue(appointment.bookingType).label
        : appointment.specialty;

    return GestureDetector(
      onTap: () async {
        final cubit = context.read<PatientsBookingCubit>();

        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: cubit,
              child: BookingDetailsScreen(patientAppointment: appointment),
            ),
          ),
        );

        if (context.mounted) {
          try {
            context.read<HomeDoctorCubit>().getDoctorHomeData();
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
                  backgroundColor: ColorManager.linear3,
                  backgroundImage: hasImage ? NetworkImage(imageUrl) : null,
                  onBackgroundImageError: hasImage ? (_, _) {} : null,
                  child: hasImage
                      ? null
                      : Icon(Icons.person, color: ColorManager.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.font16W700black1A(),
                      ),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.font16W500gray66(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                StatusBadge.fromStatus(appointment.displayStatus),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: ColorManager.gray66.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(dateText)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: ColorManager.binkF8,
                        child: Icon(
                          Icons.arrow_forward_outlined,
                          color: ColorManager.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 24,
              color: ColorManager.grayB3.withValues(alpha: 0.5),
            ),
            Builder(
              builder: (context) {
                final status = appointment.displayStatus;
                final isStartingSoon = status == AppointmentStatus.startingSoon;
                final isInProgress = status == AppointmentStatus.inProgress;
                final isEnabled = isStartingSoon || isInProgress;

                return Align(
                  alignment: AlignmentDirectional.bottomEnd,
                  child: CustomButton(
                    text: isInProgress
                        ? context.tr('endSession')
                        : context.tr('startConsultation'),
                    width: 60,
                    height: 40,
                    color: isInProgress
                        ? ColorManager.red
                        : (isStartingSoon ? ColorManager.primary : null),
                    onPressed: isEnabled
                        ? () => handleDoctorConsultationTap(context, appointment)
                        : null,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> handleDoctorConsultationTap(
    BuildContext context,
    BookingModel appointment,
    ) async {
  final status = appointment.displayStatus;
  final isStartingSoon = status == AppointmentStatus.startingSoon;
  final cubit = context.read<PatientsBookingCubit>();

  if (isStartingSoon && cubit.hasActiveConsultation) {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ColorManager.whiteFF,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          dialogContext.tr('alertTitle'),
          style: AppTextStyles.font16W700black1A(),
        ),
        content: Text(
          dialogContext.tr('closeActiveConsultationAlert'),
          style: AppTextStyles.font16W500gray66(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              dialogContext.tr('ok'),
              style: AppTextStyles.font16W700black1A(
                color: ColorManager.primary,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
    return;
  }

  await cubit.toggleConsultation(
    appointment,
    isStart: isStartingSoon,
  );
  if (context.mounted) {
    try {
      context.read<HomeDoctorCubit>().getDoctorHomeData();
    } catch (_) {}
  }
}