import 'package:easy_localization/easy_localization.dart';

enum BookingType {
  inPerson('in_person'),
  online('online');

  final String value;
  const BookingType(this.value);



  static BookingType fromValue(String? v) =>
      BookingType.values.firstWhere(
            (e) => e.value == v,
        orElse: () => BookingType.inPerson,
      );
}

extension BookingTypeX on BookingType {
  String get label => 'booking_type.$value'.tr();
}