import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class ProfileErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const ProfileErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 48,
            color: ColorManager.primary,
          ),
          const SizedBox(height: 12),
          Text(
            context.tr('errorLoadingData'),
            style: const TextStyle(fontSize: 14, color: ColorManager.gray66),
          ),
          const SizedBox(height: 16),
          CustomButton(
            text: context.tr('retry'),
            onPressed: onRetry,
            width: 180,
            height: 46,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}