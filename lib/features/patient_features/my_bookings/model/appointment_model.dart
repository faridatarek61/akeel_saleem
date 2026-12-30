class AppointmentModel {
  final int id;
  final String date;
  final String startTime;
  final String endTime;
  final String? startsAt;
  final String? endsAt;
  final String status;
  final bool isBooked;

  const AppointmentModel({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.startsAt,
    this.endsAt,
    this.status = 'available',
    this.isBooked = false,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    final startsAt = json['starts_at']?.toString();
    final endsAt = json['ends_at']?.toString();
    final rawDate = json['date']?.toString() ?? startsAt ?? '';
    final date = rawDate.split('T').first;

    final startTime = (json['start_time']?.toString().isNotEmpty ?? false)
        ? json['start_time'].toString()
        : _extractTime(startsAt);

    final endTime = (json['end_time']?.toString().isNotEmpty ?? false)
        ? json['end_time'].toString()
        : _extractTime(endsAt);

    final status = json['status']?.toString() ?? 'available';
    final isBooked = json['is_booked'] == true ||
        json['is_booked'] == 1 ||
        (json['status'] != null && status.toLowerCase() != 'available');

    return AppointmentModel(
      id: int.tryParse('${json['id']}') ?? 0,
      date: date,
      startTime: startTime,
      endTime: endTime,
      startsAt: startsAt,
      endsAt: endsAt,
      status: status,
      isBooked: isBooked,
    );
  }

  static String _extractTime(String? iso) {
    if (iso == null || iso.isEmpty) return '';
    final tIndex = iso.indexOf('T');
    if (tIndex == -1 || tIndex + 6 > iso.length) return '';
    return iso.substring(tIndex + 1, tIndex + 6);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date,
        'start_time': startTime,
        'end_time': endTime,
        if (startsAt != null) 'starts_at': startsAt,
        if (endsAt != null) 'ends_at': endsAt,
        'status': status,
        'is_booked': isBooked,
      };

  bool isSameSlot(AppointmentModel other) {
    if (id != 0 && other.id != 0) return id == other.id;
    if (startsAt != null && other.startsAt != null) {
      return startsAt == other.startsAt && endsAt == other.endsAt;
    }
    return date == other.date &&
        startTime == other.startTime &&
        endTime == other.endTime;
  }

  DateTime? get startDateTime =>
      (startsAt != null ? DateTime.tryParse(startsAt!) : null) ??
      DateTime.tryParse('$date $startTime');

  DateTime? get endDateTime =>
      (endsAt != null ? DateTime.tryParse(endsAt!) : null) ??
      DateTime.tryParse('$date $endTime');
}
