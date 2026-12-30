import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/screens/otp_screen.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/widgets/part_two_create_acc.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_cubit.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_states.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/otp_account_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../utils/routes/app_routes.dart';
import '../../../../../shared_features/auth/login/view/widgets/part_one_login.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _countryCodeNotifier = ValueNotifier<String>('+966');
  final _genderNotifier = ValueNotifier<String?>(null);
  final _termsAcceptedNotifier = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _birthDateController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _countryCodeNotifier.dispose();
    _genderNotifier.dispose();
    _termsAcceptedNotifier.dispose();
    super.dispose();
  }

  bool get _isFormComplete =>
      _nameController.text.trim().isNotEmpty &&
      _emailController.text.trim().isNotEmpty &&
      _mobileController.text.trim().isNotEmpty &&
      _birthDateController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty &&
      _confirmPasswordController.text.isNotEmpty &&
      _genderNotifier.value != null &&
      _termsAcceptedNotifier.value;

  void _onRegisterPressed(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final gender = _genderNotifier.value;
    if (gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text(context.tr("selectGender")),
        ),
      );
      return;
    }

    if (!_termsAcceptedNotifier.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.primary,
          content: Text(context.tr("mustAcceptTerms")),
        ),
      );
      return;
    }

    context.read<CreateAccountCubit>().CreateAccount(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      countryCode: _countryCodeNotifier.value,
      mobile: _mobileController.text.trim(),
      gender: gender,
      birthDate: _birthDateController.text.trim(),
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      termsAccepted: _termsAcceptedNotifier.value,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateAccountCubit, CreateAccountStates>(
      listener: (context, state) {
        if (state is CreateAccountSuccess) {
          final countryCode = _countryCodeNotifier.value;
          final mobile = _mobileController.text.trim();
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => BlocProvider(
                create: (_) => getIt<VerifyAccountCubit>(),
                child: VerifyAccountScreen(
                  countryCode: countryCode,
                  mobile: mobile,
                ),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is CreateAccountError) {
          final failure = state.failure;
          return CustomBackGround(
            isScrollable: false,
            child: FailureView(
              failure: state.failure,
              onRetry: () {
                if (failure.isConnectionIssue || failure is ServerFailure) {
                  _onRegisterPressed(context);
                } else {
                  context.read<CreateAccountCubit>().reset();
                }
              },
            ),
          );
        }
        return CustomBackGround(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  PartOneAuth(
                    text: context.tr("create_account"),
                    textDis: context.tr("welcome_back"),
                  ),
                  PartTwoCreateAcc(
                    nameController: _nameController,
                    emailController: _emailController,
                    mobileController: _mobileController,
                    birthDateController: _birthDateController,
                    passwordController: _passwordController,
                    confirmPasswordController: _confirmPasswordController,
                    countryCodeNotifier: _countryCodeNotifier,
                    genderNotifier: _genderNotifier,
                    termsAcceptedNotifier: _termsAcceptedNotifier,
                  ),
                  BlocSelector<CreateAccountCubit, CreateAccountStates, bool>(
                    selector: (state) => state is CreateAccountLoading,
                    builder: (context, isLoading) {
                      if (isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return ListenableBuilder(
                        listenable: Listenable.merge([
                          _nameController,
                          _emailController,
                          _mobileController,
                          _birthDateController,
                          _passwordController,
                          _confirmPasswordController,
                          _genderNotifier,
                          _termsAcceptedNotifier,
                        ]),
                        builder: (context, _) {
                          return CustomButton(
                            text: context.tr("create_account"),
                            onPressed: _isFormComplete
                                ? () => _onRegisterPressed(context)
                                : null,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
