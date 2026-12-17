
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

extension CubitExt<T> on Cubit<T> {
  @protected
  void safeEmit(T state) {
    if (!isClosed) {
      emit(state);
    }
  }
}

extension BlocExt<E, S> on Bloc<E, S> {
  @protected
  void safeEmit(S state) {
    if (!isClosed) {
      emit(state);
    }
  }
}