import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/home/model/user_home_model.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/home_cubit/home_states.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:akel_saleem/features/shared_features/notification/view/screens/notification_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeCubit extends Cubit<HomeStates> {
  final HomeService homeService;
  HomeCubit(this.homeService) : super(HomeInitial());

  Future<void> getHomeData() async {
    safeEmit(HomeLoading());

    final result = await homeService.getHomeData();

    result.fold(
      (failure) => safeEmit(HomeError(failure)),
      (response) {
        final data = response.data ?? const UserHomeModel();
        unreadNotificationsCount.value = data.unreadNotifications;
        safeEmit(HomeSuccess(data));
      },
    );
  }
}
