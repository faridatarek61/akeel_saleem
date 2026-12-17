import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/screens/send_code_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/widgets/custom_forget_password_widget.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_cubit.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen();

  @override
  State<ForgetPasswordScreen> createState() => ForgetPasswordScreenState();
}

class ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    final email = _emailController.text.trim();
    final cubit = context.read<ForgotPasswordCubit>();

    final success = await cubit.forgotPassword(email);
    if (!mounted) return;

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: cubit,
            child: SendCodeScreen(email: email),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text(cubit.state.errorMessage ?? 'somethingWentWrong'.tr()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomForgetPasswordWidget(
      title: 'forgot_password.title'.tr(),
      subTitle: 'forgot_password.description'.tr(),
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr("forgot_password.email_number_label"),
            style: AppTextStyles.font16W700black1A(),
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: _emailController,
            validator: (value) => (value == null || value.trim().isEmpty)
                ? context.tr("forgot_password.email_number_hint")
                : null,
            hint: context.tr("forgot_password.email_number_hint"),
          ),
          const SizedBox(height: 20),
        ],
      ),
      button: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
        builder: (context, state) {
          return CustomButton(
            text: state.isLoading
                ? context.tr("loading")
                : context.tr("forgot_password.send_verification_code"),
            onPressed: state.isLoading ? null : _sendCode,
          );
        },
      ),
    );
  }
}
