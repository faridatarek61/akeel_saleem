import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RegisterPageLayout extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;
  final String? buttonText;
  final VoidCallback onPressed;
  final bool isLoading;
  final Widget? footer;

  const RegisterPageLayout({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
    required this.onPressed,
    this.buttonText,
    this.isLoading = false,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(title, style: regBold(18)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(subtitle!, style: regGrey(12)),
                  ],
                  const SizedBox(height: 20),
                  ...children,
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: isLoading ? null : (buttonText ?? context.tr('continueBtn')),
              child: isLoading
                  ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
                  : null,
              onPressed: isLoading ? () {} : onPressed,
            ),
          ),
          if (footer != null) footer!,
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}