import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/mock_doctor_profile_store.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PatientHeaderCard extends StatelessWidget {
  final PatientDetailsModel patient;

  const PatientHeaderCard({super.key, required this.patient});

  void _openChat(BuildContext context) {
    final myUid = FirebaseAuth.instance.currentUser?.uid ??
        'doctor_${MockDoctorProfileStore.profile.id}';
    final patientUid = 'patient_${patient.id}';

    Navigator.pushNamed(
      context,
      AppRoutes.ChatScreen,
      arguments: {
        'chatId': buildChatId(myUid, patientUid),
        'myUid': myUid,
        'otherUid': patientUid,
        'otherName': patient.name,
        'otherAvatarUrl': patient.image,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: patient.image.isEmpty
                ? const _ImagePlaceholder(size: 56)
                : Image.network(
                    patient.image,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const _ImagePlaceholder(size: 56),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patient.name,
                  style: AppTextStyles.font16W700black1A(),
                ),
                const SizedBox(height: 4),
                Text(
                  '${patient.age} ${context.tr('yearUnit')} · ${patient.gender}',
                  style: AppTextStyles.font16W500gray66(fontSize: 12),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => _openChat(context),
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: ColorManager.binkF8,
              ),
              child: const Icon(
                Icons.chat_bubble_outline_rounded,
                color: ColorManager.primary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  final double size;

  const _ImagePlaceholder({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      color: ColorManager.linear3,
      child: const Icon(Icons.person, color: ColorManager.primary),
    );
  }
}
