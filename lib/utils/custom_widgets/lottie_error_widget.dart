import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class LottieErrorWidget extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;
  final double size;

  const LottieErrorWidget({
    super.key,
    this.message,
    required this.onRetry,
    this.size = 220,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
           ImageAssets.eror_akl,
              width: size,
              height: size,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.error_outline,
                size: 80,
                color: ColorManager.primary,
              ),
            ),
            if (message != null && message!.trim().isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: AppTextStyles.font16W700black1A(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.black1A,
                ),
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                foregroundColor: ColorManager.whiteFF,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              onPressed: onRetry,
              child: Text(
                context.tr("retry"),
                style: AppTextStyles.font14W800whiteFF(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
