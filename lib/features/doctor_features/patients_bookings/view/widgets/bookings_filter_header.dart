import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum BookingPeriod { current, previous }

class BookingsFilterHeader extends StatelessWidget {
  final BookingPeriod selectedPeriod;
  final AppointmentStatus? selectedStatus;
  final ValueChanged<BookingPeriod> onPeriodChanged;
  final ValueChanged<AppointmentStatus?> onStatusChanged;

  const BookingsFilterHeader({
    super.key,
    required this.selectedPeriod,
    required this.selectedStatus,
    required this.onPeriodChanged,
    required this.onStatusChanged,
  });

  List<(AppointmentStatus?, String)> get _statusFilters =>
      selectedPeriod == BookingPeriod.current
          ? const [
              (null, 'allBookings'),
              (AppointmentStatus.inProgress, 'statusInProgress'),
              (AppointmentStatus.startingSoon, 'statusSoon'),
              (AppointmentStatus.upcoming, 'statusUpcoming'),
            ]
          : const [
              (null, 'allBookings'),
              (AppointmentStatus.completed, 'statusCompleted'),
              (AppointmentStatus.cancelled, 'statusCancelled'),
              (AppointmentStatus.noShow, 'statusNoShow'),
            ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: ColorManager.whiteFF,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _PeriodTab(
                    label: context.tr('currentBookings'),
                    isSelected: selectedPeriod == BookingPeriod.current,
                    onTap: () => onPeriodChanged(BookingPeriod.current),
                  ),
                ),
                Expanded(
                  child: _PeriodTab(
                    label: context.tr('previousBookings'),
                    isSelected: selectedPeriod == BookingPeriod.previous,
                    onTap: () => onPeriodChanged(BookingPeriod.previous),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < _statusFilters.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  _StatusFilterChip(
                    label: context.tr(_statusFilters[i].$2),
                    isSelected: selectedStatus == _statusFilters[i].$1,
                    onTap: () => onStatusChanged(_statusFilters[i].$1),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PeriodTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorManager.linear3.withValues(alpha: 0.65)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: isSelected
              ? AppTextStyles.font16W700black1A(
                  color: ColorManager.primary,
                  fontSize: 15,
                )
              : AppTextStyles.font16W500gray66(fontSize: 15),
        ),
      ),
    );
  }
}

class _StatusFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _StatusFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? ColorManager.primary : ColorManager.whiteFF,
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? null
              : Border.all(
                  color: ColorManager.grayB3.withValues(alpha: 0.35),
                ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Ping AR + LT',
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? ColorManager.whiteFF : ColorManager.gray66,
          ),
        ),
      ),
    );
  }
}
