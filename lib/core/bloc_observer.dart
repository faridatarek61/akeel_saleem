import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBlocObserver extends BlocObserver {
  final Map<BlocBase, Stopwatch> _timers = {};

  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    _log('onCreate', '${bloc.runtimeType}');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);

    final from = change.currentState.runtimeType.toString();
    final to = change.nextState.runtimeType.toString();

    String took = '';
    if (to.endsWith('Loading')) {
      _timers[bloc] = Stopwatch()..start();
    } else if (to.endsWith('Success') || to.endsWith('Error')) {
      final ms = _timers.remove(bloc)?.elapsedMilliseconds;
      if (ms != null) took = ' (${ms}ms)';
    }

    _log('onChange', '${bloc.runtimeType}: $from -> $to$took');

    if (to.endsWith('Error')) {
      _log('onError', '${bloc.runtimeType}: ${_errorMessage(change.nextState)}');
    }
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {

    _log('onError', '${bloc.runtimeType}: $error');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase bloc) {
    _timers.remove(bloc);
    _log('onClose', '${bloc.runtimeType}');
    super.onClose(bloc);
  }


  String _errorMessage(dynamic state) {
    try {
      return state.message.toString();
    } catch (_) {
      return 'unknown'.tr();
    }
  }

  void _log(String tag, String message) {
    if (kDebugMode) debugPrint('$tag -- $message');
  }
}