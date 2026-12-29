import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_states.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/service/availability_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';


@injectable
class AvailabilityCubit extends Cubit<AvailabilityState> {
  final AvailabilityService service;

  final Map<DateTime, ({TimeOfDay? from, TimeOfDay? to})> _hours = {};
  final Set<DateTime> _changed = {};

  AvailabilityCubit(this.service)
      : super(AvailabilityState(date: DateUtils.dateOnly(DateTime.now())));

  bool get canSave {
    if (state.saving || !_changed.any(_isValid)) return false;
    return !_changed.contains(state.date) || _isValid(state.date);
  }

  String? _validate(TimeOfDay from, TimeOfDay to) {
    final start = _minutes(from);
    var end = _minutes(to);

    if (end == 0 && start != 0) end = 24 * 60;

    if (end == start || end - start < 60)    return 'يجب ان تكن المدة ساعة على الأقل';
    if (end < start) return 'وقت النهاية يجب ان يكن بعد وقت البداية';
    return null;
  }

  bool _isValid(DateTime date) {
    final from = _hours[date]?.from;
    final to = _hours[date]?.to;
    if (from == null || to == null) return false;
    return _validate(from, to) == null;
  }

  void setHours({TimeOfDay? from, TimeOfDay? to}) {
    if (state.saving) return;
    final date = state.date;
    final newFrom = from ?? state.from;
    final newTo = to ?? state.to;

    _hours[date] = (from: newFrom, to: newTo);
    _changed.add(date);
    _show(date);

    if (newFrom != null && newTo != null) {
      final error = _validate(newFrom, newTo);
      if (error != null) emit(state.copyWith(error: error));
    }
  }
  void _show(DateTime date) {
    final day = _hours[date];
    emit(AvailabilityState(date: date, from: day?.from, to: day?.to));
  }

  Future<void> loadDay(DateTime date) async {
    if (state.saving) return;
    _show(date);
    if (_hours.containsKey(date)) return;

    final result = await service.getDay(_date(date));
    if (isClosed || _hours.containsKey(date)) return;

    result.fold((_) {}, (response) {
      final from = _parse(response.data?.from);
      final to = _parse(response.data?.to);
      if (from == null && to == null) return;

      _hours[date] = (from: from, to: to);
      if (state.date == date) _show(date);
    });
  }



  Future<bool> save() async {
    if (!canSave) return false;
    final days = _changed.where(_isValid).toList()..sort();

    emit(state.copyWith(saving: true));

    for (final date in days) {
      final result = await service.saveHours(
        date: _date(date),
        from: _format(_hours[date]!.from!),
        to: _format(_hours[date]!.to!),
      );
      if (isClosed) return false;

      if (result.isLeft) {
        emit(state.copyWith(
          saving: false,
          error: 'تعذر حفظ يوم ${date.day}/${date.month}',
        ));
        return false;
      }
      _changed.remove(date);
    }

    emit(state.copyWith(saving: false));
    return true;
  }

  String _date(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  String _format(TimeOfDay t) => '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}';

  TimeOfDay? _parse(String? value) {
    if (value == null) return null;
    final parts = value.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }
}