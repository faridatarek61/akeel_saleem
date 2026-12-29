import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/documents_page.dart' show DocumentsPage;
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/email_otp_page.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/personal_data_page.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/professional_data_page.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/register_steps_progress.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/under_review_page.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/cubit/doctor_register_cubit.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/cubit/doctor_register_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorRegisterScreen extends StatelessWidget {


  const DoctorRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DoctorRegisterCubit>(),
      child: const _DoctorRegisterView(),
    );
  }
}

class _DoctorRegisterView extends StatefulWidget {
  const _DoctorRegisterView();

  @override
  State<_DoctorRegisterView> createState() => _DoctorRegisterViewState();
}

class _DoctorRegisterViewState extends State<_DoctorRegisterView> {
  final _pageController = PageController();
  int _step = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int step) {
    FocusScope.of(context).unfocus();
    setState(() => _step = step);
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _back() {
    if (_step == 0) {
      Navigator.maybePop(context);
    } else if (_step <= 2) {
      _goTo(_step - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DoctorRegisterCubit, DoctorRegisterStates>(
      listener: (context, state) {
        if (state is DoctorRegisterSuccess) _goTo(3);
        if (state is DoctorEmailVerified) _goTo(4);
        if (state is DoctorCodeResent) {
          showRegisterMessage(context, context.tr('codeSentToEmail'));
        }
        if (state is DoctorRegisterError) {
          showRegisterMessage(context, context.tr('somethingWentWrong'));
        }
      },
      builder: (context, state) {
        final cubit = context.read<DoctorRegisterCubit>();
        final isLoading = state is DoctorRegisterLoading;

        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Color(0xFFF0DCE5)],
              ),
            ),
            child: SafeArea(

              child: Column(
                children: [
                  _Header(showBack: _step <= 2, onBack: _back),
                  const SizedBox(height: 8),
                  RegisterStepsProgress(current: _step),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        PersonalDataPage(
                          params: cubit.params,
                          onNext: (p) {
                            cubit.saveParams(p);
                            _goTo(1);
                          },
                        ),
                        ProfessionalDataPage(
                          params: cubit.params,
                          onNext: (p) {
                            cubit.saveParams(p);
                            _goTo(2);
                          },
                        ),
                        DocumentsPage(
                          params: cubit.params,
                          isLoading: isLoading,
                          onSubmit: (p) {
                            cubit.saveParams(p);
                            cubit.register();
                          },
                        ),
                        EmailOtpPage(
                          email: cubit.params.email ?? '',
                          isLoading: isLoading,
                          onVerify: cubit.verifyEmail,
                          onResend: cubit.resendCode,
                        ),
                        UnderReviewPage(
                          onFinish: () => Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                        ),
                      ],
                    ),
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

class _Header extends StatelessWidget {
  final bool showBack;
  final VoidCallback onBack;

  const _Header({required this.showBack, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          showBack
              ? InkWell(
            onTap: onBack,
            customBorder: const CircleBorder(),
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, size: 20),
            ),
          )
              : const SizedBox(width: 44),
          Expanded(
            child: Text(
              context.tr('create_account'),
              textAlign: TextAlign.center,
              style: regBold(16),
            ),
          ),
          const SizedBox(width: 44),
        ],
      ),
    );
  }
}