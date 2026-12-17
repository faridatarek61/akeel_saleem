import 'package:akel_saleem/features/patient_features/assesments/model/assessment_options_model.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

import '../../model/past_result_model.dart';


class PastResultCard extends StatelessWidget {
  final PastResult result;

  const PastResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(result.title,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: result.ratio,
                    minHeight: 6,
                    backgroundColor: ColorManager.binkF8.withValues(alpha: 0.3),
                    valueColor: const AlwaysStoppedAnimation(ColorManager.borderColor),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text('${result.score}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color:ColorManager.borderColor)),
              Text(' / ${result.maxScore}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 6),
          Text(result.date,
              style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}