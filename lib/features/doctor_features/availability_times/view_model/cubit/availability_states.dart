import 'package:akel_saleem/features/doctor_features/availability_times/model/availability_model.dart';
import 'package:flutter/material.dart';

class AvailabilityState {
  final DateTime date;
  final TimeOfDay? from;
  final TimeOfDay? to;
  final List<Slot> slots;
  final bool loading;
  final bool saving;
  final String? error;

  const AvailabilityState({
    required this.date,
    this.from,
    this.to,
    this.slots = const [],
    this.loading = false,
    this.saving = false,
    this.error,
  });

  AvailabilityState copyWith({
    TimeOfDay? from,
    TimeOfDay? to,
    bool? loading,
    bool? saving,
    String? error,
  }) {
    return AvailabilityState(
      date: date,
      from: from ?? this.from,
      to: to ?? this.to,
      slots: slots,
      loading: loading ?? this.loading,
      saving: saving ?? this.saving,
      error: error, // بيتمسح مع كل state جديدة
    );
  }
}