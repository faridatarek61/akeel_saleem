
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/patient_features/all_doctors/view/screens/all_doctors_screen.dart';
import 'package:akel_saleem/features/patient_features/home/view/screens/home_screen.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/top_doctors_cubit/top_doctor_cubit.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view/screens/my_bookings_screen.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view/screens/profile_screen.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/model/bottom_nav_item_model.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PatientNavigation extends StatelessWidget {
  const PatientNavigation({super.key});
  @override
  Widget build(BuildContext context) {
    return MainNavigationScreen(
      items: [
        BottomNavItem(
          activeImage:ImageAssets.Sel_home_icon ,
          title: context.tr('navHome'),
          image: ImageAssets.home_icon,
          page: const HomeScreen(),
        ),
        BottomNavItem(
          activeImage:ImageAssets.Sel_doctors_icon ,

          title: context.tr('navDoctors'),
          image: ImageAssets.doctors_icon,
          page: BlocProvider(
            create: (_) => getIt<TopDoctorsCubit>()..getAllDoctors(),
            child: const AllDoctorsScreen(),
          ),
        ),
        BottomNavItem(
          activeImage:ImageAssets.Sel_Mybookings_icon ,

          title: context.tr('navMyBookings'),
          image: ImageAssets.Mybookings_icon,
          page: const MyBookingsScreen(),
        ),
        BottomNavItem(
          activeImage:ImageAssets.Sel_profile_icon ,

          title: context.tr('navProfile'),
          image: ImageAssets.profile_icon,
          page: const ProfileScreen(),
        ),
      ],
    );
  }
}
