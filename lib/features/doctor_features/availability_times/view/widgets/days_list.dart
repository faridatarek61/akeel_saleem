import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_cubit.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DaysList extends StatelessWidget {
  final DateTime selected;

  const DaysList({super.key, required this.selected});

  static const _names = [
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());

    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 14,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final date = DateUtils.addDaysToDate(today, index);
          final isSelected = DateUtils.isSameDay(date, selected);
          final color = isSelected ? ColorManager.whiteFF : ColorManager.gray66;

          return GestureDetector(
            onTap: () => context.read<AvailabilityCubit>().loadDay(date),
            child: Container(
              width: 68,
              decoration: BoxDecoration(
                color:
                isSelected ? ColorManager.primary : ColorManager.whiteFF,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_names[date.weekday - 1],
                      style: TextStyle(fontSize: 12, color: color)),
                  Text('${date.day}',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: color)),
                  Icon(Icons.circle,
                      size: 6,
                      color: isSelected ? color : Colors.transparent),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
