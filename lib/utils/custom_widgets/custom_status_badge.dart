import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String _labelKey;
  final Color _color;


  const StatusBadge._(this._labelKey, this._color, {super.key});

  // ─── حالات الحجز ───
  const StatusBadge.completed({Key? key})
      : this._('statusCompleted', const Color(0xFF2E9E5B), key: key);

  const StatusBadge.cancelled({Key? key})
      : this._('statusCancelled', const Color(0xFFE53935), key: key);

  const StatusBadge.noShow({Key? key})
      : this._('statusNoShow', const Color(0xFFC27A12), key: key);

  const StatusBadge.inProgress({Key? key})
      : this._('statusInProgress', const Color(0xFF7B3FE4), key: key);

  const StatusBadge.startingSoon({Key? key})
      : this._('statusSoon', const Color(0xFFE08A1E), key: key);

  const StatusBadge.upcoming({Key? key})
      : this._('statusUpcoming', const Color(0xFF2F6FE4), key: key);

  // ─── حالة الدكتور ───
  const StatusBadge.available({Key? key})
      : this._('available', const Color(0xFF2E9E5B), key: key);

  const StatusBadge.unavailable({Key? key})
      : this._('unavailable', const Color(0xFFE53935), key: key);


  factory StatusBadge.fromStatus(AppointmentStatus status, {Key? key}) {
    return switch (status) {
      AppointmentStatus.completed => StatusBadge.completed(key: key),
      AppointmentStatus.cancelled => StatusBadge.cancelled(key: key),
      AppointmentStatus.noShow => StatusBadge.noShow(key: key),
      AppointmentStatus.inProgress => StatusBadge.inProgress(key: key),
      AppointmentStatus.startingSoon => StatusBadge.startingSoon(key: key),
      AppointmentStatus.upcoming => StatusBadge.upcoming(key: key),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        border: Border.all(color: _color),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        context.tr(_labelKey),
        style: TextStyle(
          color: _color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}