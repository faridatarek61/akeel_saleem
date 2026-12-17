import 'package:akel_saleem/core/validator.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PartTwoLogin extends StatelessWidget {
  TextEditingController passwordController;
  TextEditingController emailController;
  PartTwoLogin({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr("userName"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        CustomTextField(
          controller: emailController,
          validator: (value) => (value == null || value.trim().isEmpty)
              ? context.tr("enterUserName")
              : null,
          hint: context.tr("enterUserName"),
        ),
        const SizedBox(height: 20),
        Text(context.tr("password"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        CustomTextField(
          controller: passwordController,
          validator: (value) => Validators.password(context, value),
          isPassword: true,
          hint: context.tr("enterPassword"),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Spacer(),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.ForgetpasswordScreen);
              },
              child: Text(
                context.tr("forgetPassword?"),
                style: AppTextStyles.font14W800whiteFF(
                  color: ColorManager.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 70),
      ],
    );
  }
}
