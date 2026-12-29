import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/patient_features/assesments/view/screens/assessment_question_screen.dart';
import 'package:akel_saleem/features/patient_features/assesments/view/widgets/past_result_card.dart';
import 'package:akel_saleem/features/patient_features/assesments/view_model/cubit/assessment_cubit.dart';
import 'package:akel_saleem/features/patient_features/assesments/view_model/cubit/assessment_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class AssessmentsScreen extends StatelessWidget {

  final int testId;

  const AssessmentsScreen({super.key, this.testId = 1});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>getIt<AssessmentCubit>()..loadHistory(),
      child: _AssessmentsView(testId: testId),
    );
  }
}

class _AssessmentsView extends StatelessWidget {
  final int testId;

  const _AssessmentsView({required this.testId});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AssessmentCubit>();

    return BlocConsumer<AssessmentCubit, AssessmentState>(
      listenWhen: (p, c) =>
      (p.status == AssessmentStatus.starting &&
          c.status == AssessmentStatus.inProgress) ||
          (c.status == AssessmentStatus.failure && c.error != null),
      listener: (context, state) {
        if (state.status == AssessmentStatus.inProgress) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: cubit,
                child: const AssessmentQuestionScreen(),
              ),
            ),
          );
        } else if (state.status == AssessmentStatus.failure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.error!)));
        }
      },
      builder: (context, state) {
        final loading = state.status == AssessmentStatus.loadingHistory ||
            state.status == AssessmentStatus.initial;
        final starting = state.status == AssessmentStatus.starting;

        return Scaffold(
          appBar: AppBar(
            title: Text(context.tr('psychTestsTitle')),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: loading
                      ? const Center(child: CircularProgressIndicator())
                      : RefreshIndicator(
                    onRefresh: cubit.loadHistory,
                    child: state.history.isEmpty
                        ? ListView(
                      children: [
                        const SizedBox(height: 120),
                        Center(child: Text(context.tr('noPreviousResults'))),
                      ],
                    )
                        : ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            context.tr('previousResults'),
                            style: const TextStyle(
                                fontSize: 12, color: ColorManager.borderColor),
                          ),
                        ),
                        ...state.history
                            .map((r) => PastResultCard(result: r)),
                      ],
                    ),
                  ),
                ),
                CustomButton(
                  text: context.tr('startNewTest'),
                  child: starting
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : null,
                  onPressed: () => cubit.startTest(testId),
                ),
                SizedBox(height: 50,)
              ],
            ),
          ),
        );
      },
    );
  }
}