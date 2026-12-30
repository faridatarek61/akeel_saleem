
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/otp_account_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../../utils/style/color_manager.dart';
import '../../../../../shared_features/auth/forget_password/view/widgets/custom_forget_password_widget.dart';

class VerifyAccountScreen extends StatefulWidget {
  final String countryCode;
  final String mobile;

  const VerifyAccountScreen({
    super.key,
    required this.countryCode,
    required this.mobile,
  });

  @override
  State<VerifyAccountScreen> createState() => _VerifyAccountScreenState();
}

class _VerifyAccountScreenState extends State<VerifyAccountScreen> {
  static const String _testCode = '1234';

  final PinInputController _pinController =
  PinInputController(text: _testCode);
  String _pinCode = _testCode;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: ColorManager.primary,
        content: Text(message),
      ),
    );
  }

  void _verify() {
    final code = _pinCode.trim();

    if (code.length != 4) {
      _showMessage('pleaseEnterVerificationCode'.tr());
      return;
    }

    context.read<VerifyAccountCubit>().verify(
      countryCode: widget.countryCode,
      mobile: widget.mobile,
      code: code,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerifyAccountCubit, VerifyAccountState>(
      listener: (context, state) {
        if (state.status == VerifyAccountStatus.error) {
          _showMessage(state.message ?? 'invalidVerificationCode'.tr());
        } else if (state.status == VerifyAccountStatus.verified) {
          if (state.message != null) _showMessage(state.message!);
          Navigator.of(context).pushReplacementNamed(AppRoutes.LoginScreen);
        }
      },
      builder: (context, state) {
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
              const SizedBox(height: 60),
            ],
          ),
          button: CustomButton(
            text: state.isLoading
                ? context.tr("loading")
                : context.tr("verification_code.verify"),
            onPressed: state.isLoading ? null : _verify,
          ),
        );
      },
    );
  }
}