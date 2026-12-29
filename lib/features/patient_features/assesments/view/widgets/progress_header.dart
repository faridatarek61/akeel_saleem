import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class ProgressHeader extends StatelessWidget {
  final double progress;
  final int current;
  final int total;

  const ProgressHeader({
    super.key,
    required this.progress,
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr('progressOf', namedArgs: {'current': '$current', 'total': '$total'}),
            style: const TextStyle(fontSize: 13, color:ColorManager.primary,fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor:ColorManager.primary.withValues(alpha: 0.3),
            valueColor: const AlwaysStoppedAnimation(ColorManager.primary),
          ),
        ),
      ],
    );
  }
}