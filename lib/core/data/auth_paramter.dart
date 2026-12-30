import 'package:dio/dio.dart';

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
  final String? countryCode;
  final String? mobile;
  final String? birthDate;
  final bool? termsAccepted;
  final String? verificationCode;

  final String? yearsOfExperience;
  final String? licenseNumber;
  final String? specialization;
  final String? clinic;
  final String? consultationPrice;
  final bool? acceptedTerms;

  final String? licenseFilePath;
  final String? identityFilePath;
  final String? certificatesFilePath;

  final String? bio;
  final String? imagePath;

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
    this.countryCode,
    this.mobile,
    this.birthDate,
    this.termsAccepted,
    this.verificationCode,
    this.yearsOfExperience,
    this.licenseNumber,
    this.specialization,
    this.clinic,
    this.consultationPrice,
    this.acceptedTerms,
    this.licenseFilePath,
    this.identityFilePath,
    this.certificatesFilePath,
    this.bio,
    this.imagePath,
  });

  Map<String, dynamic> toMap() => {
    if (username != null) 'username': username,
    if (password != null) 'password': password,
    if (fcmId != null) 'fcm_id': fcmId,
    if (name != null) 'name': name,
    if (email != null) 'email': email,
    if (currentPassword != null) 'current_password': currentPassword,
    if (newPassword != null) 'password': newPassword,
    if (confirmPassword != null) 'password_confirmation': confirmPassword,
    if (code != null) 'code': code,
    if (gender != null) 'gender': gender,
    if (phone != null) 'phone': phone,
    if (countryCode != null) 'country_code': countryCode,
    if (mobile != null) 'mobile': mobile,
    if (birthDate != null) 'birth_date': birthDate,
    if (termsAccepted != null) 'terms_accepted': termsAccepted,
    if (verificationCode != null) 'verification_code': verificationCode,
    if (yearsOfExperience != null) 'years_of_experience': yearsOfExperience,
    if (licenseNumber != null) 'license_number': licenseNumber,
    if (specialization != null) 'specialization': specialization,
    if (clinic != null) 'clinic': clinic,
    if (consultationPrice != null) 'consultation_price': consultationPrice,
    if (acceptedTerms != null) 'accepted_terms': acceptedTerms! ? 1 : 0,
  };

  FormData toFormData() => FormData.fromMap(toMap());

  Future<FormData> toDoctorFormData() async => FormData.fromMap({
    ...toMap(),
    if (licenseFilePath != null)
      'medical_license': await MultipartFile.fromFile(licenseFilePath!),
    if (identityFilePath != null)
      'identity': await MultipartFile.fromFile(identityFilePath!),
    if (certificatesFilePath != null)
      'certificates': await MultipartFile.fromFile(certificatesFilePath!),
  });

  Future<FormData> toDoctorProfileFormData() async => FormData.fromMap({
    if (name != null) 'full_name': name,
    if (specialization != null) 'specialization': specialization,
    if (clinic != null) 'workplace': clinic,
    if (consultationPrice != null) 'session_price': consultationPrice,
    if (yearsOfExperience != null) 'years_of_experience': yearsOfExperience,
    if (licenseNumber != null) 'license_number': licenseNumber,
    if (bio != null) 'bio': bio,
    if (imagePath != null) 'image': await MultipartFile.fromFile(imagePath!),
  });

  AuthParameter copyWith({
    String? code,
    String? username,
    String? password,
    String? fcmId,
    String? name,
    String? email,
    String? currentPassword,
    String? newPassword,
    String? confirmPassword,
    String? gender,
    String? phone,
    String? countryCode,
    String? mobile,
    String? birthDate,
    bool? termsAccepted,
    String? verificationCode,
    String? yearsOfExperience,
    String? licenseNumber,
    String? specialization,
    String? clinic,
    String? consultationPrice,
    bool? acceptedTerms,
    String? licenseFilePath,
    String? identityFilePath,
    String? certificatesFilePath,
    String? bio,
    String? imagePath,
  }) {
    return AuthParameter._(
      code: code ?? this.code,
      username: username ?? this.username,
      password: password ?? this.password,
      fcmId: fcmId ?? this.fcmId,
      name: name ?? this.name,
      email: email ?? this.email,
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      mobile: mobile ?? this.mobile,
      birthDate: birthDate ?? this.birthDate,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      verificationCode: verificationCode ?? this.verificationCode,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      specialization: specialization ?? this.specialization,
      clinic: clinic ?? this.clinic,
      consultationPrice: consultationPrice ?? this.consultationPrice,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      licenseFilePath: licenseFilePath ?? this.licenseFilePath,
      identityFilePath: identityFilePath ?? this.identityFilePath,
      certificatesFilePath: certificatesFilePath ?? this.certificatesFilePath,
      bio: bio ?? this.bio,
      imagePath: imagePath ?? this.imagePath,
    );
  }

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
    required String name,
    required String email,
    required String countryCode,
    required String mobile,
    required String gender,
    required String birthDate,
    required String password,
    required String passwordConfirmation,
    required bool termsAccepted,
    String fcmId = '',
  }) : this._(
    name: name,
    email: email,
    countryCode: countryCode,
    mobile: mobile,
    gender: gender,
    birthDate: birthDate,
    password: password,
    confirmPassword: passwordConfirmation,
    termsAccepted: termsAccepted,
    fcmId: fcmId,
  );


  const AuthParameter.verifyAccount({
    required String countryCode,
    required String mobile,
    required String verificationCode,
  }) : this._(
    countryCode: countryCode,
    mobile: mobile,
    verificationCode: verificationCode,
  );

  const AuthParameter.editProfile({
    String? email,
    String? newPassword,
    String? name,
    String? phone,
  }) : this._(
    email: email,
    name: name,
    newPassword: newPassword,
    phone: phone,
  );

  const AuthParameter.editDoctorProfile({
    required String name,
    required String specialization,
    required String clinic,
    required String consultationPrice,
    required String yearsOfExperience,
    required String licenseNumber,
    String? bio,
    String? imagePath,
  }) : this._(
    name: name,
    specialization: specialization,
    clinic: clinic,
    consultationPrice: consultationPrice,
    yearsOfExperience: yearsOfExperience,
    licenseNumber: licenseNumber,
    bio: bio,
    imagePath: imagePath,
  );

  const AuthParameter.empty() : this._();

  const AuthParameter.verifyEmail({
    required String email,
    required String code,
  }) : this._(email: email, code: code);

  const AuthParameter.resendCode({required String email})
      : this._(email: email);
}