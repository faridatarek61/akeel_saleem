import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';

class LoginData {
  final UserModel? user;
  final String? token;
  final bool? isExpired;

  LoginData({this.user, this.token, this.isExpired});

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      user: json['user'] != null
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      token: json['token'] as String?,
      isExpired: json['isExpired'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
    'token': token,
    'isExpired': isExpired,
  };
}