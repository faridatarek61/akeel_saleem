class PastResult {
  final int id;
  final int testId;
  final String title;
  final int score;
  final int maxScore;
  final String date;

  const PastResult({
    required this.id,
    required this.testId,
    required this.title,
    required this.score,
    required this.maxScore,
    required this.date,
  });

  double get ratio => maxScore == 0 ? 0 : score / maxScore;

  factory PastResult.fromJson(Map<String, dynamic> json) => PastResult(
    id: json['id'],
    testId: json['test_id'],
    title: json['title'] ?? '',
    score: json['score'],
    maxScore: json['max_score'],
    date: json['date'] ?? '',
  );
}