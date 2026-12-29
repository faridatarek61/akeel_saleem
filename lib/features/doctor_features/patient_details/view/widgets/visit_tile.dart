
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/tile_decoration.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:flutter/material.dart';

class VisitTile extends StatelessWidget {
  final PatientVisitModel visit;

  const VisitTile({super.key, required this.visit});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: tileDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${visit.time}  •  ${visit.date}',
              style: AppTextStyles.font16W700black1A().copyWith(fontSize: 12),
            ),
          ),
          const Icon(Icons.calendar_today_outlined, size: 16),
        ],
      ),
    );
  }
}