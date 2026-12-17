import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_status_badge.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart' show ColorManager;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class BookingDetailsCard extends StatelessWidget {
  final BookingModel booking;
  const BookingDetailsCard({super.key, required this.booking});

  String _paymentLabel(BuildContext context, String method) => switch (method) {
    'cash' => context.tr('cash'),
    'visa' => context.tr('visa'),
    _ => method,
  };

  @override
  Widget build(BuildContext context) {
    final slot = booking.firstSlot;
    final start = booking.startDateTime;
    final type = BookingType.fromValue(booking.bookingType);
    final place = booking.clinicLocation.trim();

    final showPlace = type == BookingType.inPerson && place.isNotEmpty;

    return SectionCard(
      child: Column(
        children: [

          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(booking.doctorImage),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            booking.doctorName,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.font16W700black1A(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusBadge.fromStatus(booking.displayStatus),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking.specialty,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),


          if (start != null)
            _DetailRow(
              label: context.tr('dateLabel'),
              value: start.fullLabel(context),
            ),
          if (slot != null)
            _DetailRow(
              label: context.tr('timeLabel'),
              value: formatSlotTime(context, slot.startTime),
            ),
          _DetailRow(label: context.tr('visitType'), value: type.value),
          if (showPlace)
            _DetailRow(label: context.tr('placeLabel'), value: place),
          _DetailRow(
            label: context.tr('paymentLabel'),
            value: _paymentLabel(context, booking.paymentMethod),
          ),

          const Divider(height: 24),


          Row(
            children: [
              Text(
                context.tr('priceLabel'),
                style: AppTextStyles.font16W700black1A(),
              ),
              const Spacer(),
              Text(
                '${booking.sessionPrice.toStringAsFixed(0)} ${context.tr("currency")}',
                style: AppTextStyles.font16W700black1A(
                  color: ColorManager.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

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