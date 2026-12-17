import 'package:akel_saleem/features/patient_features/assesments/model/assessment_result_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_session_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/past_result_model.dart';
import 'package:equatable/equatable.dart';

import '../../model/assessment_question_model.dart';


enum AssessmentStatus {
  initial,
  loadingHistory,
  historyLoaded,
  starting,
  inProgress,
  submitting,
  completed,
  failure,
}

class AssessmentState extends Equatable {
  final AssessmentStatus status;
  final List<PastResult> history;
  final AssessmentSession? session;
  final int currentIndex;
  final Map<int, int> answers;
  final AssessmentResult? result;
  final String? error;

  const AssessmentState({
    this.status = AssessmentStatus.initial,
    this.history = const [],
    this.session,
    this.currentIndex = 0,
    this.answers = const {},
    this.result,
    this.error,
  });

  AssessmentQuestion? get currentQuestion {
    final s = session;
    if (s == null || s.questions.isEmpty) return null;
    return s.questions[currentIndex];
  }

  int get total => session?.questions.length ?? 0;
  bool get isLast => total > 0 && currentIndex == total - 1;
  double get progress => total == 0 ? 0 : (currentIndex + 1) / total;

  int? get selectedOptionId {
    final q = currentQuestion;
    return q == null ? null : answers[q.id];
  }

  bool get canGoNext => selectedOptionId != null;

  AssessmentState copyWith({
    AssessmentStatus? status,
    List<PastResult>? history,
    AssessmentSession? session,
    int? currentIndex,
    Map<int, int>? answers,
    AssessmentResult? result,
    String? error,
    bool clearError = false,
  }) =>
      AssessmentState(
        status: status ?? this.status,
        history: history ?? this.history,
        session: session ?? this.session,
        currentIndex: currentIndex ?? this.currentIndex,
        answers: answers ?? this.answers,
        result: result ?? this.result,
        error: clearError ? null : (error ?? this.error),
      );

  @override
  List<Object?> get props =>
      [status, history, session, currentIndex, answers, result, error];
}