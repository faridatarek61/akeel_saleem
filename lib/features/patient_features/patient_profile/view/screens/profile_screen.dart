import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/patient_features/assesments/view/screens/assessment_screen.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/widgets/account_section.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/widgets/profile_header.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/widgets/settings_section.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/widgets/support_section.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/cubit/profile_cubit.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/cubit/profile_states.dart';
import 'package:akel_saleem/features/shared_features/Chane_language/view/widgets/custom_show_language_sheet.dart';
import 'package:akel_saleem/features/shared_features/auth/delete_account/view/widgets/delete_account_sheet.dart';
import 'package:akel_saleem/features/shared_features/auth/logout/view/widgets/show_logout_sheet.dart';
import 'package:akel_saleem/features/shared_features/support/view/screens/about_app_screen.dart';
import 'package:akel_saleem/features/shared_features/support/view/screens/contact_us_screen.dart';
import 'package:akel_saleem/features/shared_features/support/view/screens/help_screen.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/logout_section.dart' show LogoutSection;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF8A6A7C),
            fontWeight: FontWeight.bold,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..loadProfile(),
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final user = TokenStorage.user ?? state.user;
          final isLoading = state.status == ProfileStatus.loading && user == null;

          return Scaffold(
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileHeader(
                    title: 'profile.title'.tr(),
                    name: isLoading
                        ? 'loading'.tr()
                        : (user?.fullName.isNotEmpty == true
                            ? user!.fullName
                            : 'profile.title'.tr()),
                    email: isLoading ? '' : (user?.email ?? ''),
                    imageUrl: user?.imageUrl,
                  ),
                  _label('profile.account'.tr()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: AccountSection(
                      onEditProfile: () async {
                        await Navigator.pushNamed(
                          context,
                          AppRoutes.EditProfileScreen,
                        );
                        if (context.mounted) {
                          context.read<ProfileCubit>().loadProfile();
                        }
                      },
                      onTests: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AssessmentsScreen(testId: 1)),
                        );
                      },
                      onPrescriptions: () {
                        Navigator.pushNamed(context, AppRoutes.prescriptionScreen);

                      },
                      onWallet: () {},
                    ),
                  ),
                  _label('profile.settings'.tr()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SettingsSection(
                      notificationsEnabled: _notificationsEnabled,
                      onNotificationsChanged: (v) {
                        setState(() => _notificationsEnabled = v);
                      },
                      onLanguageTap: () {
                        showLanguageSheet(context);
                      },
                    ),
                  ),
                  _label('profile.support'.tr()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SupportSection(
                      onHelp: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const HelpScreen()),
                        );
                      },
                      onAbout: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AboutAppScreen()),
                           );
                      },
                      onContact: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ContactUsScreen()));},
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: LogoutSection(
                      onLogout: () => showLogoutSheet(
                        context,
                        onConfirm: () {},
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton(child: Text(context.tr("deleteAccount"),style: AppTextStyles.font16W700black1A(color: ColorManager.red),),onPressed: (){
                      showDeleteAccountSheet(context);
                    },),
                  ),
                  const SizedBox(height: 200),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}