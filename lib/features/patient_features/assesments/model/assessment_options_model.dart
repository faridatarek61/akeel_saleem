class AssessmentOption {
  final int id;
  final String text;

  const AssessmentOption({required this.id, required this.text});

  factory AssessmentOption.fromJson(Map<String, dynamic> json) =>
      AssessmentOption(id: json['id'], text: json['text'] ?? '');
}






