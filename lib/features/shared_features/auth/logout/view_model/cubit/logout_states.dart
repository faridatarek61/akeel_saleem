abstract class LogoutStates {}
class LogoutInital extends LogoutStates{}
class LogoutLoading extends LogoutStates{}
class LogoutSuccess extends LogoutStates{
  final bool isLogout;
  LogoutSuccess(this.isLogout);
}
class LogoutFailure extends LogoutStates{
  final String error;
  LogoutFailure(this.error);
}
