enum SlotStatus { available, booked, unavailable }

class Slot {
  final String time; // "09:00"
  final SlotStatus status;

  const Slot({required this.time, required this.status});

  factory Slot.fromJson(Map<String, dynamic> json) {
    return Slot(
      time: json['time'] as String,
      status: SlotStatus.values.firstWhere(
            (s) => s.name == json['status'],
        orElse: () => SlotStatus.unavailable,
      ),
    );
  }
}

class DayAvailability {
  final String? from;
  final String? to;
  final List<Slot> slots;

  const DayAvailability({this.from, this.to, this.slots = const []});

  factory DayAvailability.fromJson(Map<String, dynamic> json) {
    final list = json['slots'] as List? ?? [];
    return DayAvailability(
      from: json['from'] as String?,
      to: json['to'] as String?,
      slots: list.map((e) => Slot.fromJson(e)).toList(),
    );
  }
}