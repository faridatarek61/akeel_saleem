import 'package:akel_saleem/features/patient_features/assesments/model/assessment_question_model.dart';

class AssessmentSession {
  final int attemptId;
  final int testId;
  final String title;
  final List<AssessmentQuestion> questions;

  const AssessmentSession({
    required this.attemptId,
    required this.testId,
    required this.title,
    required this.questions,
  });

  factory AssessmentSession.fromJson(Map<String, dynamic> json) =>
      AssessmentSession(
        attemptId: json['attempt_id'],
        testId: json['test_id'],
        title: json['title'] ?? '',
        questions: (json['questions'] as List? ?? [])
            .map((e) => AssessmentQuestion.fromJson(e))
            .toList(),
      );
}
