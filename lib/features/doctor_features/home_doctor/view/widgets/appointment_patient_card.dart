

import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/patient_booking_card.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/screens/booking_details_screen.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentPatientCard extends StatelessWidget {
  final BookingModel appointment;

  const AppointmentPatientCard({super.key, required this.appointment});

  String get _statusLabel => switch (appointment.displayStatus) {
    AppointmentStatus.inProgress => 'statusInProgress'.tr(),
    AppointmentStatus.startingSoon => 'startingSoonLabel'.tr(),
    AppointmentStatus.upcoming => 'upcomingAppointmentLabel'.tr(),
    AppointmentStatus.completed => 'statusCompleted'.tr(),
    AppointmentStatus.cancelled => 'statusCancelled'.tr(),
    AppointmentStatus.noShow => 'statusNoShow'.tr(),
  };

  Future<void> _openDetails(BuildContext context) async {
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

    // تحديث القائمة بعد الرجوع
    if (context.mounted) {
      cubit.getDoctorAppointments();
      try {
        context.read<HomeDoctorCubit>().getDoctorHomeData();
      } catch (_) {}
    }
  }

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

    return GestureDetector(
      onTap: () => _openDetails(context),
      child: SectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  _statusLabel,
                  style: AppTextStyles.font16W500gray66(
                    color: ColorManager.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                Text(
                  BookingType.fromValue(appointment.bookingType).label,
                  style: AppTextStyles.font16W500gray66(
                    color: ColorManager.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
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
                        dateText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.font16W500gray66(fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(
              height: 28,
              color: ColorManager.grayB3.withValues(alpha: 0.3),
            ),
            Row(
              children: [
                Flexible(
                  child: Builder(
                    builder: (context) {
                      final status = appointment.displayStatus;
                      final isStartingSoon =
                          status == AppointmentStatus.startingSoon;
                      final isInProgress =
                          status == AppointmentStatus.inProgress;
                      final isEnabled = isStartingSoon || isInProgress;

                      return CustomButton(
                        onPressed: isEnabled
                            ? () => handleDoctorConsultationTap(
                          context,
                          appointment,
                        )
                            : null,
                        text: isInProgress
                            ? context.tr('endSession')
                            : context.tr('startConsultation'),
                        color: isInProgress
                            ? ColorManager.red
                            : (isStartingSoon
                            ? ColorManager.primary.withValues(alpha: 0.8)
                            : null),
                        fontColor: ColorManager.whiteFF,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 15),
                Flexible(
                  child: CustomButton(
                    onPressed: () => _openDetails(context),
                    text: context.tr('appointmentDetails'),
                    color: ColorManager.linear3,
                    fontColor: ColorManager.primary,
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