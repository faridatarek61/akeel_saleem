class PaymentOption {
  final String id;
  final String label;
  final bool isNewCard;

  const PaymentOption({
    required this.id,
    required this.label,
    this.isNewCard = false,
  });

  factory PaymentOption.fromJson(Map<String, dynamic> json) {
    return PaymentOption(
      id: (json['id'] ?? '').toString(),
      label: json['label'] ?? '',
      isNewCard: json['is_new_card'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'label': label,
    'is_new_card': isNewCard,
  };
}