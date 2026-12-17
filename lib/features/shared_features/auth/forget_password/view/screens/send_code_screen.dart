import 'dart:async';

import 'package:akel_saleem/features/shared_features/auth/forget_password/view/screens/change_password_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view/widgets/custom_forget_password_widget.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_cubit.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class SendCodeScreen extends StatefulWidget {
  final String email;
  const SendCodeScreen({super.key, required this.email});

  @override
  State<SendCodeScreen> createState() => _SendCodeScreenState();
}

class _SendCodeScreenState extends State<SendCodeScreen> {
  Timer? _timer;
  int _secondsLeft = 60;

  final PinInputController _pinController = PinInputController();

  String _pinCode = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = 60;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_secondsLeft == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  String get _formattedTime {
    final minutes = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  Future<void> _verifyCode() async {
    final code = _pinCode.trim();

    if (code.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text('pleaseEnterVerificationCode'.tr()),
        ),
      );
      return;
    }

    final cubit = context.read<ForgotPasswordCubit>();

    final success = await cubit.checkResetCode(email: widget.email, code: code);

    if (!mounted) return;

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: cubit,
            child: ChangePasswordScreen(email: widget.email, code: code),
          ),
        ),
      );
    } else {
      final error = cubit.state.errorMessage;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text(error ?? 'invalidVerificationCode'.tr()),
        ),
      );
    }
  }

  Future<void> _resendCode() async {
    if (_secondsLeft != 0) return;

    final cubit = context.read<ForgotPasswordCubit>();

    final success = await cubit.forgotPassword(widget.email);

    if (!mounted) return;

    if (success) {
      _pinController.clear();
      setState(() {
        _pinCode = '';
      });

      _startTimer();
    } else {
      final error = cubit.state.errorMessage;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text(error ?? 'resendCodeFailed'.tr()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final PinInputController _pinController = PinInputController();
    String _pinCode = '';
    return CustomForgetPasswordWidget(
      title: 'verification_code.title'.tr(),
      subTitle: 'verification_code.description'.tr(),
      widget: Column(
        children: [
          MaterialPinField(
            length: 4,
            pinController: _pinController,
            keyboardType: TextInputType.number,
            onChanged: (code) => _pinCode = code,
            onCompleted: (code) => _pinCode = code,
            theme: MaterialPinTheme(
              shape: MaterialPinShape.circle,
              cellSize: const Size(60, 60),
              spacing: 14,
              borderWidth: 1,
              focusedBorderWidth: 1,
              borderColor: ColorManager.whiteFF,
              focusedBorderColor: ColorManager.primary,
              filledBorderColor: ColorManager.primary,
              fillColor: ColorManager.whiteFF,
              focusedFillColor: ColorManager.whiteFF,
              filledFillColor: ColorManager.whiteFF,
              textStyle: AppTextStyles.font16W700black1A(),
            ),
          ),

          const SizedBox(height: 20),
          BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
            builder: (context, state) {
              final canResend = _secondsLeft == 0 && !state.isLoading;

              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.tr("notSent"),
                    style: AppTextStyles.font16W500gray66(),
                  ),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: canResend ? _resendCode : null,
                    child: Text(
                      context.tr("resend"),
                      style: AppTextStyles.font16W700black1A(
                        color: canResend ? ColorManager.primary : Colors.grey,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 16),

          Text(
            _formattedTime,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 60),
        ],
      ),
      button: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
        builder: (context, state) {
          return CustomButton(
            text: state.isLoading
                ? context.tr("loading")
                : context.tr("verification_code.verify"),
            onPressed: state.isLoading ? null : _verifyCode,
          );
        },
      ),
    );
  }
}
