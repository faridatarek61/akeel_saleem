import 'package:akel_saleem/features/doctor_features/availability_times/model/availability_model.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view/screens/availabilty_screen.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_states.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class SlotsSection extends StatelessWidget {
  final AvailabilityState state;

  const SlotsSection({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Row(
          children: [
            _legend('متاح', ColorManager.green),
            _legend('محجوز', ColorManager.primary),
            _legend('غير متاح', ColorManager.grayB3),
          ],
        ),
        const SizedBox(height: 16),
        if (state.slots.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text('لا توجد مواعيد في هذا اليوم'),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: state.slots.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.3,
            ),
            itemBuilder: (_, index) => _slot(state.slots[index]),
          ),
      ],
    );
  }

  Widget _legend(String text, Color color) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 16),
      child: Row(
        children: [
          Icon(Icons.circle, size: 9, color: color),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(fontSize: 12, color: ColorManager.gray66)),
        ],
      ),
    );
  }

  Widget _slot(Slot slot) {
    final color = switch (slot.status) {
      SlotStatus.available => ColorManager.green,
      SlotStatus.booked => ColorManager.primary,
      SlotStatus.unavailable => ColorManager.grayB3,
    };
    final parts = slot.time.split(':');

    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: slot.status == SlotStatus.booked
            ? ColorManager.binkF8
            : color.withValues(alpha: 0.08),
        border: Border.all(
          color: slot.status == SlotStatus.booked
              ? ColorManager.borderColor
              : color.withValues(alpha: 0.25),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        formatTime(int.parse(parts[0]), int.parse(parts[1])),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          decoration: slot.status == SlotStatus.unavailable
              ? TextDecoration.lineThrough
              : null,
        ),
      ),
    );
  }
}