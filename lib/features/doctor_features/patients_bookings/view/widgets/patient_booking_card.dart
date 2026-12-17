import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_status_badge.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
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
        final deleted = await Navigator.pushNamed(
          context,
          AppRoutes.bookingDetailsScreen,
          arguments: appointment.id,
        );
        if (deleted == true && context.mounted) {
          context.read<PatientsBookingCubit>().getDoctorAppointments();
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
            Container(

              decoration: BoxDecoration(color:ColorManager.gray66.withOpacity(0.1),borderRadius: BorderRadius.circular(24)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(dateText)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:5.0),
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
            Divider(height: 24,color: ColorManager.grayB3.withOpacity(0.5),),
            Align(
              alignment: AlignmentGeometry.bottomEnd,
                child: CustomButton(onPressed: (){},text: "بدء الاستشارة",width: 60,height: 40,))
          ],
        ),
      ),
    );
  }
}