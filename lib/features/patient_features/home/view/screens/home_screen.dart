import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/home_info_card.dart';
import 'package:akel_saleem/features/patient_features/home/view/screens/top_doctors_section.dart';
import 'package:akel_saleem/features/patient_features/home/view/widgets/home_header.dart';
import 'package:akel_saleem/features/patient_features/home/view/screens/upComing_appointment.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:akel_saleem/utils/custom_widgets/title_section_custom.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/glass_container.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      appBar: AppBar(
        backgroundColor: ColorManager.primary,
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: Image.asset(ImageAssets.logoSplash, width: 100),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('welcomeAhmed'),
              style: AppTextStyles.font14W800whiteFF(fontSize: 18),
            ),
            Text(
              context.tr('howDoYouFeelToday'),
              style: AppTextStyles.font14W800whiteFF(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GlassContainer(
              width: 48,
              height: 48,
              borderRadius: 24,
              child: const Icon(
                Icons.notifications_none,
                color: ColorManager.whiteFF,
                size: 30,
              ),
            ),
          ),
        ],
      ),
      isScrollable: false,
      child: Column(
        children: [
          const HomeHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const UpcomingAppointmentCard(),
                const SizedBox(height: 20),
                SectionTitleCustom(
                  title: context.tr('topDoctors'),
                  onAction: () =>
                      MainNavigationScreen.maybeOf(context)?.goTo(1),
                ),
                const SizedBox(height: 10),
                TopDoctorsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
