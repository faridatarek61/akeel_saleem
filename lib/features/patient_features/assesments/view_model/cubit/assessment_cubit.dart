import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/assesments/view_model/cubit/assessment_states.dart';
import 'package:akel_saleem/features/patient_features/assesments/view_model/service/assessment_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:injectable/injectable.dart';

@injectable
class AssessmentCubit extends Cubit<AssessmentState> {
  final AssessmentService _service;

  AssessmentCubit(this._service) : super(const AssessmentState());

  static const _defaultError = 'حدث خطأ، حاول مرة أخرى';

  Future<void> loadHistory() async {
    safeEmit(state.copyWith(
      status: AssessmentStatus.loadingHistory,
      clearError: true,
    ));

    final result = await _service.getResults();

    result.fold(
          (failure) => safeEmit(state.copyWith(
        status: AssessmentStatus.failure,
        error: failure.message,
      )),
          (response) {
        if (response.isSuccess && response.data != null) {
          safeEmit(state.copyWith(
            status: AssessmentStatus.historyLoaded,
            history: response.data!,
          ));
        } else {
          safeEmit(state.copyWith(
            status: AssessmentStatus.failure,
            error: response.message ?? _defaultError,
          ));
        }
      },
    );
  }

  Future<void> startTest(int testId) async {
    safeEmit(state.copyWith(
      status: AssessmentStatus.starting,
      clearError: true,
    ));

    final result = await _service.start(testId);

    result.fold(
          (failure) => safeEmit(state.copyWith(
        status: AssessmentStatus.failure,
        error: failure.message,
      )),
          (response) {
        if (response.isSuccess && response.data != null) {
          safeEmit(AssessmentState(
            status: AssessmentStatus.inProgress,
            history: state.history,
            session: response.data!,
            currentIndex: 0,
            answers: const {},
          ));
        } else {
          safeEmit(state.copyWith(
            status: AssessmentStatus.failure,
            error: response.message ?? _defaultError,
          ));
        }
      },
    );
  }

  void selectOption(int optionId) {
    final q = state.currentQuestion;
    if (q == null || state.status == AssessmentStatus.submitting) return;
    safeEmit(state.copyWith(
      answers: {...state.answers, q.id: optionId},
      clearError: true,
    ));
  }

  Future<void> next() async {
    if (!state.canGoNext || state.status == AssessmentStatus.submitting) return;
    if (state.isLast) {
      await _submit();
    } else {
      safeEmit(state.copyWith(
        currentIndex: state.currentIndex + 1,
        clearError: true,
      ));
    }
  }

  void previous() {
    if (state.currentIndex > 0) {
      safeEmit(state.copyWith(
        currentIndex: state.currentIndex - 1,
        clearError: true,
      ));
    }
  }

  Future<void> _submit() async {
    final session = state.session;
    if (session == null) return;

    safeEmit(state.copyWith(
      status: AssessmentStatus.submitting,
      clearError: true,
    ));

    final result = await _service.submit(session.attemptId, state.answers);

    result.fold(

          (failure) => safeEmit(state.copyWith(
        status: AssessmentStatus.inProgress,
        error: failure.message,
      )),
          (response) {
        if (response.isSuccess && response.data != null) {
          safeEmit(state.copyWith(
            status: AssessmentStatus.completed,
            result: response.data!,
          ));
        } else {
          safeEmit(state.copyWith(
            status: AssessmentStatus.inProgress,
            error: response.message ?? _defaultError,
          ));
        }
      },
    );
  }
}