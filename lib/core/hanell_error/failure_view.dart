import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../utils/image_assets_manager.dart';

class FailureView extends StatelessWidget {
  final Failure failure;
  final VoidCallback onRetry;
  const FailureView({super.key, required this.failure, required this.onRetry});

  String get _lottie => switch (failure) {
    NetworkFailure() || TimeoutFailure() => ImageAssets.eror_akl,
    ServerFailure() => ImageAssets.eror_akl,
    _ => ImageAssets.eror_akl,
  };

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset(_lottie, width: 250),
          const SizedBox(height: 12),
          Text(failure.message, style: AppTextStyles.font16W700black1A()),
          const SizedBox(height: 16),
          CustomButton(text: context.tr('retry'), onPressed: onRetry),
        ],
      ),
    );
  }
}