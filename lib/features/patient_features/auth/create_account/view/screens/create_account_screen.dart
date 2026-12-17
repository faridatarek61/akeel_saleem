import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/widgets/part_two_create_acc.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_cubit.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_states.dart';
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
  final _passwordController = TextEditingController();
  final _genderNotifier = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _genderNotifier.dispose();
    super.dispose();
  }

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


    context.read<CreateAccountCubit>().CreateAccount(
     email:  _emailController.text.trim(),
     newPassword:  _passwordController.text,
    name:  _nameController.text.trim(),
    gender: gender,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateAccountCubit, CreateAccountStates>(
      listener: (context, state) {
        if (state is CreateAccountSuccess) {
          Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen);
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
          PartOneAuth(text: context.tr("create_account"),
            textDis: context.tr("welcome_back"),),
          PartTwoCreateAcc(
            nameController: _nameController,
            emailController: _emailController,
            passwordController: _passwordController,
            genderNotifier: _genderNotifier,
          ),
          BlocSelector<CreateAccountCubit, CreateAccountStates, bool>(
            selector: (state) => state is CreateAccountLoading,
            builder: (context, isLoading) {
              return isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                text: context.tr("create_account"),
                onPressed: () => _onRegisterPressed(context),
              );
            },
          ),
        ],
      ),
    ),
        ),
      );
    } );
  }
}