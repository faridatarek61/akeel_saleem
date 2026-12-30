import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/home/view/widgets/doctor_card.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_cubit.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_states.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TopDoctorsSection extends StatelessWidget {
  final int? limit;

  const TopDoctorsSection({super.key, this.limit = 4});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is HomeError) {
          return FailureView(
            failure: state.failure,
            onRetry: () => context.read<HomeCubit>().getHomeData(),
          );
        }

        if (state is HomeSuccess) {
          final topDoctors = state.homeData.topDoctors;
          if (topDoctors.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text(context.tr('noDoctors'))),
            );
          }

          final doctors = limit == null ? topDoctors : topDoctors.take(limit!);

          return Column(
            children: doctors
                .map(
                  (doctor) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DoctorCard(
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
                    ),
                  ),
                )
                .toList(),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}