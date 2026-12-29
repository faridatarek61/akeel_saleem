

import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view/screens/availabilty_screen.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/widgets/logout_section.dart';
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
import 'package:akel_saleem/utils/custom_widgets/custom_appBar.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class SettingsDoctorProfileScreen extends StatefulWidget {
  const SettingsDoctorProfileScreen({super.key});

  @override
  State<SettingsDoctorProfileScreen> createState() => _SettingsDoctorProfileScreenState();
}

class _SettingsDoctorProfileScreenState extends State<SettingsDoctorProfileScreen> {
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

          return CustomBackGround(
            appBar: CustomAppBar(title: Text(context.tr("settings")),),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('profile.settings'.tr()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SettingsSection(
                      onAvailabilityTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AvailabilityScreen()),
                        );
                      },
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