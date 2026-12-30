import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view/widgets/account_type_bottom_sheet.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view/widgets/part_one_login.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view/widgets/part_two_login.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view_model/cubit/login_cubit.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view_model/cubit/login_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _login(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    context.read<LoginCubit>().login(
      _emailController.text.trim(),
      _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) async {
        if (state is LoginSuccess) {
          final data = state.response.data;
          final token = data?.token;

          if (token != null) {
            await TokenStorage.saveSession(token: token, user: data?.user);
            if (kDebugMode) debugPrint('TOKEN: ${TokenStorage.token}');

          }

          if (!context.mounted) return;
          Navigator.pushReplacementNamed(context, AppRoutes.bottomNavPatientScreen);
        }
      },
      builder: (context, state) {
        if (state is LoginError) {
          final failure = state.failure;
          return CustomBackGround(
            isScrollable: false,
            child: FailureView(
              failure: state.failure,
              onRetry: () {
                if (failure.isConnectionIssue || failure is ServerFailure) {
                  _login(context);
                } else {
                  context.read<LoginCubit>().reset();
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
                    text: context.tr("welcome"),
                    textDis: context.tr("welcome_back"),
                  ),
                  PartTwoLogin(
                    emailController: _emailController,
                    passwordController: _passwordController,
                  ),
                  state is LoginLoading
                      ? const Center(child: CircularProgressIndicator())
                      : CustomButton(
                    text: context.tr("login"),
                    onPressed: () => _login(context),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(context.tr("no_account")),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: () =>showAccountTypeBottomSheet(context),
                        child: Text(
                          context.tr("create_account"),
                          style: AppTextStyles.font16W700black1A(
                            color: ColorManager.primary,
                          ),
                        ),
                      ),
                    ],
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
