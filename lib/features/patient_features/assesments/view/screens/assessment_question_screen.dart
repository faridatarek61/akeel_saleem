import 'package:akel_saleem/features/patient_features/assesments/view_model/cubit/assessment_cubit.dart';
import 'package:akel_saleem/features/patient_features/assesments/view_model/cubit/assessment_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/option_tile.dart';

import '../widgets/progress_header.dart';
import '../widgets/question_card.dart';
import '../widgets/result_sheet.dart';

class AssessmentQuestionScreen extends StatelessWidget {
  const AssessmentQuestionScreen({super.key});

  void _showResult(BuildContext context, AssessmentState state) {
    final cubit = context.read<AssessmentCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => ResultSheet(
        title: state.session!.title,
        result: state.result!,
        onHome: () => Navigator.of(context).popUntil((r) => r.isFirst),
        onNewTest: () {
          Navigator.pop(sheetContext);
          Navigator.pop(context);
          cubit.loadHistory();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssessmentCubit, AssessmentState>(
      listenWhen: (p, c) =>
      (p.status != c.status && c.status == AssessmentStatus.completed) ||
          (c.error != null &&
              c.error != p.error &&
              c.status == AssessmentStatus.inProgress),
      listener: (context, state) {
        if (state.status == AssessmentStatus.completed) {
          _showResult(context, state);
        } else if (state.error != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.error!)));
        }
      },
      builder: (context, state) {
        final q = state.currentQuestion;
        if (q == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final cubit = context.read<AssessmentCubit>();
        final submitting = state.status == AssessmentStatus.submitting;

        return Scaffold(
          appBar: AppBar(
            title: Text(state.session!.title),
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_outlined, size:25),
              onPressed: () {
                if (state.currentIndex == 0) {
                  Navigator.pop(context);
                } else {
                  cubit.previous();
                }
              },
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ProgressHeader(
                  progress: state.progress,
                  current: state.currentIndex + 1,
                  total: state.total,
                ),
                const SizedBox(height: 16),
                QuestionCard(number: state.currentIndex + 1, text: q.text),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    itemCount: q.options.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final o = q.options[i];
                      return OptionTile(
                        text: o.text,
                        selected: state.selectedOptionId == o.id,
                        onTap: () => cubit.selectOption(o.id),
                      );
                    },
                  ),
                ),
                CustomButton(
                  width: double.infinity,
                  onPressed: state.canGoNext && !submitting ? cubit.next : null,
                  child: submitting
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : null,
                  text: submitting ? null : (state.isLast ? context.tr('finishBtn') : context.tr('next')),
                ),
                SizedBox(height: 100,)
              ],
            ),
          ),
        );
      },
    );
  }
}