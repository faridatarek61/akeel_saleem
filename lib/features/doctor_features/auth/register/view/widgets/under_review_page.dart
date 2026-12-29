import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class UnderReviewPage extends StatelessWidget {
  final VoidCallback onFinish;

  const UnderReviewPage({super.key, required this.onFinish});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFF1DC),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.access_time,
                      size: 36,
                      color: Color(0xFFF2A33A),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(context.tr('accountUnderReview'), style: regBold(18)),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      context.tr('accountUnderReviewDesc'),
                      textAlign: TextAlign.center,
                      style: regGrey(12).copyWith(height: 1.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: context.tr('enterApp'),
              onPressed: onFinish,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
