import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

extension DateX on DateTime {

  String get apiDate =>
      '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';


  String dayName(BuildContext context) => context.tr('days.$weekday');


  String fullLabel(BuildContext context) =>
      '${dayName(context)}، $day ${context.tr('months.$month')}';
}


String formatSlotTime(BuildContext context, String hhmm) {
  final parts = hhmm.split(':');
  final h = int.tryParse(parts[0]) ?? 0;
  final m = parts.length > 1 ? parts[1].padLeft(2, '0') : '00';
  final h12 = h % 12 == 0 ? 12 : h % 12;
  final suffix = context.tr(h >= 12 ? 'pm' : 'am');
  return '$h12:$m $suffix';
}