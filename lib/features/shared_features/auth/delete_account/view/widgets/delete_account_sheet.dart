
import 'dart:ui';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/screens/create_account_screen.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view_model/cubit/login_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_bottom_sheet.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> showDeleteAccountSheet(
    BuildContext context, {
      VoidCallback? onConfirm,
    }) {
  return showCustomBottomSheet(
    context: context,
    imageBackground: const Color(0xFFFDE8E8),
    image: Image.asset(ImageAssets.profile_delet),
    title: 'profile.deleteAccount'.tr(),
    description: 'deleteAccount_confirm'.tr(),
    child: Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              backgroundColor: ColorManager.whiteFF,
              padding: const EdgeInsets.symmetric(vertical: 12),
              side: BorderSide(color: ColorManager.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'cancel'.tr(),
              style: TextStyle(color: ColorManager.primary),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () async {
              final navigator = Navigator.of(context, rootNavigator: true);
              Navigator.pop(context);

              await getIt<AuthService>().deleteAccount();
              await TokenStorage.clear();
              onConfirm?.call();

              if (navigator.mounted) {
                navigator.pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider(
                      create: (_) => getIt<LoginCubit>(),
                      child: const CreateAccountScreen(),
                    ),
                  ),
                      (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'confirm'.tr(),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    ),
  );
}