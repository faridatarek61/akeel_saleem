import 'package:dio/dio.dart';

class AuthParameter {
  final String? code;
  final String? username;
  final String? password;
  final String? fcmId;
  final String? name;
  final String? email;
  final String? currentPassword;
  final String? newPassword;
  final String? confirmPassword;
  final String? gender;
  final String? phone;

  const AuthParameter._({
    this.code,
    this.username,
    this.password,
    this.fcmId,
    this.name,
    this.email,
    this.currentPassword,
    this.newPassword,
    this.confirmPassword,
    this.gender,
    this.phone,
  });

  Map<String, dynamic> toMap() => {
    if (username != null) 'username': username,
    if (password != null) 'password': password,
    if (fcmId != null && fcmId!.isNotEmpty) 'fcm_id': fcmId,
    if (name != null) 'name': name,
    if (email != null) 'email': email,
    if (currentPassword != null) 'current_password': currentPassword,
    if (newPassword != null) 'password': newPassword,
    if (confirmPassword != null) 'password_confirmation': confirmPassword,
    if (code != null) 'code': code,
    if (gender != null) 'gender': gender,
    if (phone != null) 'phone': phone,
  };

  FormData toFormData() => FormData.fromMap(toMap());

  const AuthParameter.login({
    required String email,
    required String password,
    String? fcmId,
  }) : this._(email: email, password: password, fcmId: fcmId);

  const AuthParameter.forgetPassword({required String email})
      : this._(email: email);

  const AuthParameter.resetCode({required String email, required String code})
      : this._(email: email, code: code);

  const AuthParameter.resetPassword({
    required String email,
    required String code,
    required String newPassword,
    required String confirmPassword,
  }) : this._(
    email: email,
    code: code,
    newPassword: newPassword,
    confirmPassword: confirmPassword,
  );

  const AuthParameter.createAccount({
    required String email,
    required String newPassword,
    required String name,
    required String gender,
    required String  phone,
  }) : this._(
    email: email,
    name: name,
    newPassword: newPassword,
    gender: gender,
    phone: phone,
  );

  const AuthParameter.editProfile({
     String? email,
     String? newPassword,
 String? name,
     String ?phone,
  }) : this._(
    email: email,
    name: name,
    newPassword: newPassword,
    phone: phone,
  );
}