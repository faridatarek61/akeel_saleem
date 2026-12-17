import 'package:akel_saleem/features/patient_features/assesments/model/assessment_options_model.dart';

class AssessmentQuestion {
  final int id;
  final String text;
  final List<AssessmentOption> options;

  const AssessmentQuestion({
    required this.id,
    required this.text,
    required this.options,
  });

  factory AssessmentQuestion.fromJson(Map<String, dynamic> json) =>
      AssessmentQuestion(
        id: json['id'],
        text: json['text'] ?? '',
        options: (json['options'] as List? ?? [])
            .map((e) => AssessmentOption.fromJson(e))
            .toList(),
      );
}