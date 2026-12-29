
import 'package:akel_saleem/features/doctor_features/doctor_profile/view/screens/doctor_profile_screen.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/screens/home_doctor_screen.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/screens/patients_booking_screen.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/model/bottom_nav_item_model.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DoctorNavigation extends StatelessWidget {
  const DoctorNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return MainNavigationScreen(
      items: [
        BottomNavItem(
          activeImage:ImageAssets.Sel_home_icon ,
          title: context.tr('navHome'),
          image: ImageAssets.home_icon,
          page: const HomeDoctorScreen(),
        ),
        BottomNavItem(
          activeImage:ImageAssets.Sel_Mybookings_icon ,

          title: context.tr('navDoctors'),
          image: ImageAssets.Mybookings_icon,
          page: const PatientsBookingScreen(),
        ),
        BottomNavItem(
          activeImage:ImageAssets.Sel_Mybookings_icon ,

          title: context.tr('navMyBookings'),
          image: ImageAssets.Mybookings_icon,
          page: const PatientsBookingScreen(),
        ),
        BottomNavItem(
          activeImage:ImageAssets.Sel_profile_icon ,

          title: context.tr('navProfile'),
          image: ImageAssets.profile_icon,
          page: const DoctorProfileScreen(),
        ),
      ],
    );  }
}
