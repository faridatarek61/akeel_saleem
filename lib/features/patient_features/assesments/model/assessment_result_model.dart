class AssessmentResult {
  final int score;
  final int maxScore;
  final String level;
  final String message;

  const AssessmentResult({
    required this.score,
    required this.maxScore,
    required this.level,
    required this.message,
  });

  factory AssessmentResult.fromJson(Map<String, dynamic> json) =>
      AssessmentResult(
        score: json['score'],
        maxScore: json['max_score'],
        level: json['level'] ?? '',
        message: json['message'] ?? '',
      );
}
