import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../doctor_details/model/date_model.dart';

class BookingSummaryCard extends StatelessWidget {
  final DoctorModel doctor;
  final DateTime date;
  final AppointmentModel slot;
  final BookingType bookingType;

  const BookingSummaryCard({
    super.key,
    required this.doctor,
    required this.date,
    required this.slot,
    required this.bookingType,
  });

  @override
  Widget build(BuildContext context) {
    final place = doctor.clinicLocation.trim() ;
    final showPlace = bookingType == BookingType.inPerson && place.isNotEmpty;

    return SectionCard(
      child: Column(
        children: [

          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(
                  doctor.image,
                ),
              ),

              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctor.name, style: AppTextStyles.font16W700black1A()),
                    const SizedBox(height: 4),
                    Text(
                      doctor.specialty,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),


          _InfoRow(
            label: context.tr('dateLabel'),
            value: date.fullLabel(context),
          ),
          _InfoRow(
            label: context.tr('timeLabel'),
            value: formatSlotTime(context, slot.startTime),
          ),
          _InfoRow(
            label: context.tr('visitType'),
            value: bookingType.value,
          ),
          if (showPlace)
            _InfoRow(label: context.tr('placeLabel'), value: place),

          const Divider(height: 24),


          Row(
            children: [
              Text(
                context.tr('priceLabel'),
                style: AppTextStyles.font16W700black1A(),
              ),
              const Spacer(),
              Text(
                doctor.sessionPrice.toStringAsFixed(0),
                style: AppTextStyles.font16W700black1A(
                  color: ColorManager.primary,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                context.tr('currency'),
                style: const TextStyle(color: ColorManager.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}