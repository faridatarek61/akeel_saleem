import 'package:akel_saleem/features/patient_features/home/view/widgets/search_bar.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/upcomming_alert.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 100,
          padding: const EdgeInsets.fromLTRB(16, 50, 16, 24),
          decoration: const BoxDecoration(
            color: ColorManager.primary,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
          child: Column(
            children: [
              const SizedBox(height:5),

              SearchBarWidget(),
              const UpCommingAlert(),
            ],
          ),
        ),


      ],

    );
  }
}

