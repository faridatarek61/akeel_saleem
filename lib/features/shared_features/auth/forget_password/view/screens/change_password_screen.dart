import 'package:akel_saleem/core/validator.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/widgets/custom_forget_password_widget.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../utils/routes/app_routes.dart';
import '../../view_model/cubit/forget_password_states.dart'
    show ForgotPasswordState;

class ChangePasswordScreen extends StatefulWidget {
  ChangePasswordScreen({super.key, required this.email, required this.code});
  final String email;
  final String code;

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _passwordConfirmController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    final success = await context.read<ForgotPasswordCubit>().resetPassword(
      email: widget.email,
      code: widget.code,
      newPassword: _passwordController.text,
      passwordConfirmation: _passwordConfirmController.text,
    );

    if (!mounted) return;

    if (success) {
      _showSuccessSheet();
    } else {
      final error = context.read<ForgotPasswordCubit>().state.errorMessage;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text(error ?? 'passwordChangeFailed'.tr()),
        ),
      );
    }
  }

  void _showSuccessSheet() {
    showModalBottomSheet(
      context: context,
      constraints: const BoxConstraints(minWidth: double.infinity),
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/changeSuccss.png",
                width: 120,
                height: 120,
              ),

              const SizedBox(height: 16),

              Text(
                context.tr("passwordChanged"),
                style: AppTextStyles.font16W700black1A(fontSize: 20),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    ).then((_) {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen);
      }
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  Widget build(BuildContext context) {
    return CustomForgetPasswordWidget(
      title: 'create_new_password.title'.tr(),
      subTitle: 'create_new_password.description'.tr(),
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr("create_new_password.new_password_label"),
            style: AppTextStyles.font16W700black1A(),
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: _passwordController,
            validator: (value) => (value == null || value.trim().isEmpty)
                ? context.tr("create_new_password.new_password_hint")
                : null,
            hint: context.tr("ecreate_new_password.new_password_hint"),
          ),
          const SizedBox(height: 20),
          Text(
            context.tr("ecreate_new_password.confirm_password_label"),
            style: AppTextStyles.font16W700black1A(),
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: _passwordConfirmController,
            validator: (value) => Validators.password(context, value),
            isPassword: true,
            hint: context.tr("ecreate_new_password.confirm_password_hint"),
          ),
          const SizedBox(height: 10),
        ],
      ),
      button: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
        builder: (context, state) {
          return CustomButton(
            text: state.isLoading ? context.tr("loading") : context.tr("save"),
            onPressed: state.isLoading ? null : _resetPassword,
          );
        },
      ),
    );
  }
}
