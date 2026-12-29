import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/collapisble_siction.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/patient_card_header.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/patient_info_basic_card.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/prescribtion_patient_tile.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/titled_text_card.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/visit_tile.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/cubit/patient_details_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/cubit/patient_details_states.dart';
import 'package:akel_saleem/features/shared_features/support/view/widgets/info_shared_widgets.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientDetailsScreen extends StatelessWidget {
  final int patientId;

  const PatientDetailsScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      getIt<PatientDetailsCubit>()..getPatientDetails(patientId),
      child: InfoPageScaffold(
        title: context.tr('patientFile'),
        body: BlocBuilder<PatientDetailsCubit, PatientDetailsStates>(
          builder: (context, state) {
            if (state is PatientDetailsError) {
              return SizedBox(
                height: 400,
                child: FailureView(
                  failure: state.failure,
                  onRetry: () => context
                      .read<PatientDetailsCubit>()
                      .getPatientDetails(patientId),
                ),
              );
            }

            if (state is PatientDetailsSuccess) {
              return _PatientDetailsBody(patient: state.patient);
            }

            return const SizedBox(
              height: 300,
              child: Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}

class _PatientDetailsBody extends StatelessWidget {
  final PatientDetailsModel patient;

  const _PatientDetailsBody({required this.patient});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PatientHeaderCard(patient: patient),
        const SizedBox(height: 12),
        PatientBasicInfoCard(patient: patient),
        const SizedBox(height: 16),
        TitledTextCard(title: context.tr('visitReason'), text: patient.visitReason),
        const SizedBox(height: 16),
        TitledTextCard(
          title: context.tr('medicalSummary'),
          text: patient.medicalSummary,
        ),
        const SizedBox(height: 16),
        CollapsibleSection(
          title: context.tr('visitsHistory'),
          icon: Icons.monitor_heart_outlined,
          children: patient.visits.map((v) => VisitTile(visit: v)).toList(),
        ),
        const SizedBox(height: 12),
        CollapsibleSection(
          title: context.tr('previousPrescriptions'),
          icon: Icons.description_outlined,
          children: patient.prescriptions
              .map((p) => PrescriptionTile(prescription: p))
              .toList(),
        ),
      ],
    );
  }
}