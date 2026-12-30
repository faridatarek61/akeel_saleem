import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/home/view/widgets/doctor_card.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/top_doctors_cubit/top_doctor_cubit.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/top_doctors_cubit/top_doctors_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../utils/routes/app_routes.dart';


class AllDoctorsScreen extends StatelessWidget {
  const AllDoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      isScrollable: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorManager.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.tr('allDoctors'),
          style: AppTextStyles.font16W700black1A(
              color: ColorManager.whiteFF, fontSize: 18),
        ),
      ),
      child: BlocBuilder<TopDoctorsCubit, TopDoctorsStates>(
        builder: (context, state) {
          if (state is TopDoctorsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TopDoctorsError) {
            return FailureView(
              failure: state.failure,
              onRetry: () => context.read<TopDoctorsCubit>().getAllDoctors(),
            );
          }

          if (state is TopDoctorsSuccess) {
            if (state.doctors.isEmpty) {
              return Center(child: Text(context.tr('noDoctors')));
            }

            return NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification.metrics.extentAfter < 200 &&
                    !state.loadMoreFailed) {
                  context.read<TopDoctorsCubit>().getAllDoctors();
                }
                return false;
              },
              child: ListView.separated(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 25),
                itemCount: state.doctors.length + (state.hasMore ? 1 : 0),
                separatorBuilder: (_, __) => const SizedBox(height: 15),
                itemBuilder: (context, index) {
                  if (index == state.doctors.length) {
                    return Center(
                      child: state.loadMoreFailed
                          ? TextButton(
                        onPressed: () => context
                            .read<TopDoctorsCubit>()
                            .getAllDoctors(),
                        child: Text(context.tr('retry')),
                      )
                          : const CircularProgressIndicator(),
                    );
                  }

                  final doctor = state.doctors[index];
                  return DoctorCard(
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.DoctorDetailsScreen,
                      arguments: doctor.id,
                    ),
                    name: doctor.name,
                    specialty: doctor.specialty,
                    price: doctor.sessionPrice.toStringAsFixed(0),
                    rating: doctor.rating,
                    image: doctor.image,
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}