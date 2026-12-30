import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/home/model/user_home_model.dart';

abstract class HomeStates {}

class HomeInitial extends HomeStates {}

class HomeLoading extends HomeStates {}

class HomeError extends HomeStates {
  final Failure failure;
  HomeError(this.failure);
}

class HomeSuccess extends HomeStates {
  final UserHomeModel homeData;
  HomeSuccess(this.homeData);
}
