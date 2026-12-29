import 'package:akel_saleem/features/patient_features/assesments/model/assessment_result_model.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/style/app_text_style.dart';


class ResultSheet extends StatelessWidget {
  final String title;
  final AssessmentResult result;
  final VoidCallback onHome;
  final VoidCallback onNewTest;

  const ResultSheet({
    super.key,
    required this.title,
    required this.result,
    required this.onHome,
    required this.onNewTest,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(ImageAssets.TestImage,height:110,width: 110,),
            const SizedBox(height: 8),
            Text(context.tr('resultOf', namedArgs: {'title': title}), style:  AppTextStyles.font16W700black1A(fontSize: 14)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('${result.score}',
                    style: const TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.bold,
                        color: ColorManager.primary)),
                Text(' / ${result.maxScore}',
                    style: const TextStyle(fontSize: 25, color: ColorManager.borderColor)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              result.message,
              textAlign: TextAlign.center,
              style:  AppTextStyles.font16W700black1A(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            CustomButton(text: context.tr('navHome'), onPressed: onHome,fontColor: ColorManager.primary,color: ColorManager.whiteFF, ),
            const SizedBox(height: 10),
            CustomButton(text: context.tr('newTest'), onPressed: onNewTest),
          ],
        ),
      ),
    );
  }
}