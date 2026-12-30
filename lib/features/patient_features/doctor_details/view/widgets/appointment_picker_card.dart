import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_states.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentPicker extends StatelessWidget {
  const AppointmentPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DoctorDetailsCubit>();

    return SectionCard(
      child: BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
        buildWhen: (p, c) =>
            p.doctor != c.doctor ||
            p.selectedDate != c.selectedDate ||
            p.selectedSlot != c.selectedSlot ||
            p.slotsStatus != c.slotsStatus ||
            p.slots != c.slots ||
            p.slotsFailure != c.slotsFailure,
        builder: (context, state) {
          final date = state.selectedDate;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    context.tr('appointment'),
                    style: AppTextStyles.font16W700black1A(),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: date == null ? null : cubit.clearDate,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_outlined,
                          size: 18,
                          color: ColorManager.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          date?.fullLabel(context) ?? context.tr('selectDay'),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: date == null
                    ? _DaysRow(
                        key: const ValueKey('days'),
                        slots: state.doctor?.slots ?? const [],
                      )
                    : _SlotsGrid(key: const ValueKey('slots'), state: state),
              ),
            ],
          );
        },
      ),
    );
  }
}


class _DaysRow extends StatelessWidget {
  final List<AppointmentModel> slots;
  const _DaysRow({super.key, required this.slots});

  static const _daysCount = 7;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final days = List.generate(
      _daysCount,
      (i) => DateTime(now.year, now.month, now.day + i),
    );
    final available = slots
        .where((s) => !s.isBooked)
        .map((s) => s.date)
        .toSet();

    return SizedBox(
      height: 64,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final day = days[i];
          final enabled = slots.isEmpty || available.contains(day.apiDate);
          return _DayCircle(
            day: day,
            enabled: enabled,
            onTap: () => context.read<DoctorDetailsCubit>().selectDate(day),
          );
        },
      ),
    );
  }
}

class _DayCircle extends StatelessWidget {
  final DateTime day;
  final bool enabled;
  final VoidCallback onTap;
  const _DayCircle({
    required this.day,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: Container(
          width: 60,
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFF1F1F5),
            border: Border.all(color: const Color(0xFFEBC9DC)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  day.dayName(context),
                  style: const TextStyle(fontSize: 11),
                ),
              ),
              Text(
                '${day.day}',
                style: AppTextStyles.font16W700black1A(
                  color: ColorManager.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _SlotsGrid extends StatelessWidget {
  final DoctorDetailsState state;
  const _SlotsGrid({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.slotsStatus == SlotsStatus.loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.slotsStatus == SlotsStatus.failure && state.slotsFailure != null) {
      return FailureView(
        failure: state.slotsFailure!,
        onRetry: () =>
            context.read<DoctorDetailsCubit>().fetchSlotsForSelectedDate(),
      );
    }

    final slots = state.slotsOfSelectedDate;

    if (slots.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(child: Text(context.tr('noSlotsForDay'))),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: slots.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 48,
      ),
      itemBuilder: (context, i) {
        final slot = slots[i];
        return _SlotTile(
          text:
              '${formatSlotTime(context, slot.startTime)} - '
              '${formatSlotTime(context, slot.endTime)}',
          booked: state.isSlotBooked(slot),
          selected: state.selectedSlot?.isSameSlot(slot) ?? false,
          onTap: () => context.read<DoctorDetailsCubit>().selectSlot(slot),
        );
      },
    );
  }
}

class _SlotTile extends StatelessWidget {
  final String text;
  final bool booked;
  final bool selected;
  final VoidCallback onTap;
  const _SlotTile({
    required this.text,
    required this.booked,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    Border? border;

    if (booked) {
      bg = const Color(0xFFF1F1F5);
      fg = Colors.grey;
    } else if (selected) {
      bg = ColorManager.primary;
      fg = ColorManager.whiteFF;
    } else {
      bg = ColorManager.whiteFF;
      fg = ColorManager.primary;
      border = Border.all(color:ColorManager.borderColor);
    }

    return GestureDetector(
      onTap: booked ? null : onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(30),
          border: border,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(text, style: TextStyle(color: fg, fontSize: 13)),
        ),
      ),
    );
  }
}
