import 'package:akel_saleem/features/doctor_features/availability_times/view/screens/availabilty_screen.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_cubit.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_states.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkingHoursCard extends StatelessWidget {
  final AvailabilityState state;

  const WorkingHoursCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.access_time, color: ColorManager.primary),
              const SizedBox(width: 8),
              const Text('ساعات العمل',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(),
              if (state.saving)
                const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _timeField(context, 'من', state.from, isFrom: true),
              const SizedBox(width: 12),
              _timeField(context, 'إلى', state.to, isFrom: false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeField(
      BuildContext context,
      String label,
      TimeOfDay? time, {
        required bool isFrom,
      }) {
    final busy = state.loading || state.saving;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 8),
          InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: busy
                ? null
                : () async {
              final cubit = context.read<AvailabilityCubit>();
              final date = state.date;
              final picked = await showTimePicker(
                context: context,
                initialTime: time ??
                    TimeOfDay(hour: isFrom ? 9 : 17, minute: 0),
              );
              if (picked == null ||
                  cubit.isClosed ||
                  cubit.state.date != date) {
                return;
              }
              cubit.setHours(
                from: isFrom ? picked : null,
                to: isFrom ? null : picked,
              );
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.linear3),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    time == null ? '--:--' : formatTime(time.hour, time.minute),
                    style: TextStyle(color: ColorManager.gray66),
                  ),
                  Icon(Icons.access_time,
                      size: 18, color: ColorManager.primary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
