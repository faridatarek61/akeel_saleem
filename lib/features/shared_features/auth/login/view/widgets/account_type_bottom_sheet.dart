import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/screens/register_screen.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/screens/create_account_screen.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_bottom_sheet.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


enum AccountType { patient, doctor }

Future<void> showAccountTypeBottomSheet(BuildContext context) async {
  final type = await showCustomBottomSheet<AccountType>(
    context: context,
    image: Icon(
      Icons.person_add_alt_1_rounded,
      color:ColorManager.primary,
      size: 28,
    ),
    imageBackground: Colors.white,
    title: context.tr('create_account'),
    description: context.tr('accountTypePrompt'),
    child: const _AccountTypeOptions(),
  );

  if (type == null || !context.mounted) return;

  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => switch (type) {
        AccountType.patient => BlocProvider(
          create: (_) => getIt<CreateAccountCubit>(),
          child: const CreateAccountScreen(),
        ),
        AccountType.doctor => const DoctorRegisterScreen(),
      },
    ),
  );
}

class _AccountTypeOptions extends StatelessWidget {
  const _AccountTypeOptions();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _AccountTypeCard(
          icon: Icons.personal_injury_outlined,
          title: context.tr('patientAccount'),
          subtitle: context.tr('patientAccountDesc'),
          onTap: () => Navigator.pop(context, AccountType.patient),
        ),
        const SizedBox(height: 12),
        _AccountTypeCard(
          icon: Icons.medical_services_outlined,
          title: context.tr('doctorAccount'),
          subtitle: context.tr('doctorAccountDesc'),
          onTap: () => Navigator.pop(context, AccountType.doctor),
        ),
      ],
    );
  }
}

class _AccountTypeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AccountTypeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primary = ColorManager.primary;
    final radius = BorderRadius.circular(16);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: radius,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Icon(icon, color: ColorManager.primary, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.font16W700black1A()),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}