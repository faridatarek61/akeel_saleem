import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/home_header_doctor.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/home_info_card.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view/widgets/newest_bookings_section.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_cubit.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_states.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/home/view/widgets/home_header.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/glass_container.dart';
import 'package:akel_saleem/utils/custom_widgets/title_section_custom.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDoctorScreen extends StatelessWidget {
  const HomeDoctorScreen({super.key});

  Future<void> _refresh(BuildContext context) async {
    await Future.wait([
      context.read<HomeDoctorCubit>().getDoctorHomeData(),
      context.read<PatientsBookingCubit>().getDoctorAppointments(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    HomeDoctorCubit? existingHomeCubit;
    PatientsBookingCubit? existingBookingsCubit;
    try {
      existingHomeCubit =
          BlocProvider.of<HomeDoctorCubit>(context, listen: false);
    } catch (_) {}
    try {
      existingBookingsCubit =
          BlocProvider.of<PatientsBookingCubit>(context, listen: false);
    } catch (_) {}

    final providers = [
      if (existingHomeCubit == null)
        BlocProvider<HomeDoctorCubit>(
          create: (_) => getIt<HomeDoctorCubit>()..getDoctorHomeData(),
        ),
      if (existingBookingsCubit == null)
        BlocProvider<PatientsBookingCubit>(
          create: (_) =>
              getIt<PatientsBookingCubit>()..getDoctorAppointments(),
        ),
    ];

    final content = Builder(
      builder: (context) => CustomBackGround(
          appBar: AppBar(
            backgroundColor: ColorManager.primary,
            leadingWidth: 72,
            leading: Padding(
              padding: const EdgeInsetsDirectional.only(start: 16),
              child: Center(
                child: BlocBuilder<HomeDoctorCubit, HomeDoctorStates>(
                  builder: (context, state) {
                    final imageUrl = state is HomeDoctorSuccess
                        ? state.homeData.doctorImage.trim()
                        : '';
                    final hasImage = imageUrl.isNotEmpty;

                    return CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.white24,
                      backgroundImage:
                          hasImage ? NetworkImage(imageUrl) : null,
                      onBackgroundImageError: hasImage ? (_, _) {} : null,
                      child: hasImage
                          ? null
                          : const Icon(
                              Icons.person,
                              color: ColorManager.whiteFF,
                              size: 26,
                            ),
                    );
                  },
                ),
              ),
            ),
            title: BlocBuilder<HomeDoctorCubit, HomeDoctorStates>(
              builder: (context, state) {
                final doctorName = state is HomeDoctorSuccess &&
                        state.homeData.doctorName.trim().isNotEmpty
                    ? state.homeData.doctorName
                    : context.tr('defaultDoctorName');

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('hello'),
                      style: AppTextStyles.font14W800whiteFF(fontSize: 18),
                    ),
                    Text(
                      doctorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font14W800whiteFF(
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                  ],
                );
              },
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
              const HomeHeaderDoctor(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => _refresh(context),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    children: [
                      BlocBuilder<HomeDoctorCubit, HomeDoctorStates>(
                        builder: (context, state) {
                          if (state is HomeDoctorLoading) {
                            return const Padding(
                              padding: EdgeInsets.all(24),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          if (state is HomeDoctorError) {
                            return FailureView(
                              failure: state.failure,
                              onRetry: () => _refresh(context),
                            );
                          }

                          if (state is HomeDoctorSuccess) {
                            final data = state.homeData;
                            return Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: HomeInfoCard(
                                        title: context.tr('newRequests'),
                                        icon: Icons.event_available_outlined,
                                        value: '${data.newRequestsCount}',
                                      ),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: HomeInfoCard(
                                        title: context.tr('todayAppointments'),
                                        icon: Icons.today_outlined,
                                        value: '${data.todayAppointmentsCount}',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 15),
                                Row(
                                  children: [
                                    Expanded(
                                      child: HomeInfoCard(
                                        title: context.tr('totalPatients'),
                                        icon: Icons.people_outline,
                                        value: '${data.totalPatientsCount}',
                                      ),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: HomeInfoCard(
                                        title: context.tr('completedSessions'),
                                        icon: Icons.check_circle_outline,
                                        value: '${data.completedSessionsCount}',
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          }

                          return const SizedBox.shrink();
                        },
                      ),
                      const SizedBox(height: 20),
                      SectionTitleCustom(
                        title: context.tr('newestBookings'),
                        onAction: () =>
                            MainNavigationScreen.maybeOf(context)?.goTo(1),
                        ),

                      const SizedBox(height: 10),
                      const NewestBookingsSection(limit: 3),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    );

    if (providers.isEmpty) {
      return content;
    }

    return MultiBlocProvider(
      providers: providers,
      child: content,
    );
  }
}
