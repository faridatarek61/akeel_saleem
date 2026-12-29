import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/view_model/cubit/doctor_profile_states.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view/screens/edit_doctor_profile_screen.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view/screens/settings_doctor_profile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/doctor_profile_model.dart';
import '../../view_model/cubit/doctor_profile_cubit.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import '../widgets/profile_about_card.dart';
import '../widgets/profile_availability_card.dart';
import '../widgets/profile_error_view.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_info_tile.dart';
import '../widgets/profile_price_card.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DoctorProfileCubit>(
      create: (_) => getIt<DoctorProfileCubit>()..getDoctorProfile(),
      child: const _DoctorProfileView(),
    );
  }
}

class _DoctorProfileView extends StatefulWidget {
  const _DoctorProfileView();

  @override
  State<_DoctorProfileView> createState() => _DoctorProfileViewState();
}

class _DoctorProfileViewState extends State<_DoctorProfileView> {
  void _onSettingsTap() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsDoctorProfileScreen(),
      ),
    );

  }

  Future<void> _onEditTap(DoctorProfileModel profile) async {
    final result = await Navigator.push<Object>(
      context,
      MaterialPageRoute(
        builder: (_) => EditDoctorProfileScreen(profile: profile),
      ),
    );
    if (!mounted) return;
    final cubit = context.read<DoctorProfileCubit>();
    if (result is DoctorProfileModel) {
      cubit.applyUpdatedProfile(result);
    } else if (result == true) {
      cubit.getDoctorProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ColorManager.linear1,
              ColorManager.linear2,
              ColorManager.linear3,
            ],
          ),
        ),
        child: BlocBuilder<DoctorProfileCubit, DoctorProfileStates>(
          builder: (context, state) {
            if (state is DoctorProfileLoading || state is DoctorProfileInitial) {
              return const Center(
                child: CircularProgressIndicator(color: ColorManager.primary),
              );
            }

            if (state is DoctorProfileError) {
              return ProfileErrorView(
                onRetry: () => context.read<DoctorProfileCubit>().getDoctorProfile(),
              );
            }

            if (state is DoctorProfileSuccess) {
              return _ProfileContent(
                profile: state.profile,
                onSettingsTap: _onSettingsTap,
                onEditTap: () => _onEditTap(state.profile),
                onRefresh: () => context.read<DoctorProfileCubit>().getDoctorProfile(),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  final DoctorProfileModel profile;
  final VoidCallback onSettingsTap;
  final VoidCallback onEditTap;
  final Future<void> Function() onRefresh;

  const _ProfileContent({
    required this.profile,
    required this.onSettingsTap,
    required this.onEditTap,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: ColorManager.primary,
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: ProfileHeader(
              profile: profile,
              onSettingsTap: onSettingsTap,
              onEditTap: onEditTap,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ProfileInfoTile(
                          icon: Icons.work_outline_rounded,
                          value: '${profile.yearsOfExperience} ${context.tr('yearUnit')}',
                          label: context.tr('yearsOfExperience'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ProfileInfoTile(
                          icon: Icons.verified_outlined,
                          value: profile.licenseNumber.isEmpty
                              ? '—'
                              : profile.licenseNumber,
                          label: context.tr('medicalLicenseNumber'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ProfileAboutCard(bio: profile.bio),
                const SizedBox(height: 12),
                ProfilePriceCard(price: profile.sessionPrice),
                const SizedBox(height: 12),
                ProfileAvailabilityCard(summary: profile.availabilitySummary),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}