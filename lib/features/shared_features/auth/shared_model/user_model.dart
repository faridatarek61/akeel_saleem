class UserSettings {
  final String locale;
  final bool notificationsEnabled;

  const UserSettings({
    this.locale = 'ar',
    this.notificationsEnabled = true,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      locale: json['locale'] ?? 'ar',
      notificationsEnabled: json['notifications_enabled'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'locale': locale,
      'notifications_enabled': notificationsEnabled,
    };
  }
}

class UserModel {
  final String uid; // id
  final String fullName; // name
  final String emailNumber;
  final String email;
  final String phone; // mobile
  final String? password;
  final String? imageUrl; // photo_profile

  final int yearsOfExperience;
  final String professionalLicenseNumber;
  final String specialization;
  final String workplace;
  final double consultationPrice;

  final String? medicalLicenseUrl;
  final String? personalIdUrl;
  final String? academicCertificatesUrl;

  final bool acceptedTerms;
  final bool isemailVerified;
  final String accountStatus; // status

  // حقول جديدة من الباك
  final String countryCode;
  final DateTime? mobileVerifiedAt;
  final String? gender;
  final String? birthDate;
  final UserSettings settings;
  final String? fcmId;
  final String? socialName;
  final String? socialId;
  final String accountType;
  final List<String> providerRoles;
  final DateTime? createdAt;

  const UserModel({
    required this.uid,
    required this.fullName,
    required this.emailNumber,
    required this.email,
    this.phone = '',
    this.password,
    this.imageUrl,
    required this.yearsOfExperience,
    required this.professionalLicenseNumber,
    required this.specialization,
    required this.workplace,
    required this.consultationPrice,
    this.medicalLicenseUrl,
    this.personalIdUrl,
    this.academicCertificatesUrl,
    this.acceptedTerms = false,
    this.isemailVerified = false,
    this.accountStatus = 'pending',
    this.countryCode = '',
    this.mobileVerifiedAt,
    this.gender,
    this.birthDate,
    this.settings = const UserSettings(),
    this.fcmId,
    this.socialName,
    this.socialId,
    this.accountType = '',
    this.providerRoles = const [],
    this.createdAt,
  });

  UserModel copyWith({
    String? uid,
    String? fullName,
    String? emailNumber,
    String? email,
    String? phone,
    String? password,
    String? imageUrl,
    int? yearsOfExperience,
    String? professionalLicenseNumber,
    String? specialization,
    String? workplace,
    double? consultationPrice,
    String? medicalLicenseUrl,
    String? personalIdUrl,
    String? academicCertificatesUrl,
    bool? acceptedTerms,
    bool? isemailVerified,
    String? accountStatus,
    String? countryCode,
    DateTime? mobileVerifiedAt,
    String? gender,
    String? birthDate,
    UserSettings? settings,
    String? fcmId,
    String? socialName,
    String? socialId,
    String? accountType,
    List<String>? providerRoles,
    DateTime? createdAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      fullName: fullName ?? this.fullName,
      emailNumber: emailNumber ?? this.emailNumber,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      imageUrl: imageUrl ?? this.imageUrl,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      professionalLicenseNumber:
      professionalLicenseNumber ?? this.professionalLicenseNumber,
      specialization: specialization ?? this.specialization,
      workplace: workplace ?? this.workplace,
      consultationPrice: consultationPrice ?? this.consultationPrice,
      medicalLicenseUrl: medicalLicenseUrl ?? this.medicalLicenseUrl,
      personalIdUrl: personalIdUrl ?? this.personalIdUrl,
      academicCertificatesUrl:
      academicCertificatesUrl ?? this.academicCertificatesUrl,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      isemailVerified: isemailVerified ?? this.isemailVerified,
      accountStatus: accountStatus ?? this.accountStatus,
      countryCode: countryCode ?? this.countryCode,
      mobileVerifiedAt: mobileVerifiedAt ?? this.mobileVerifiedAt,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      settings: settings ?? this.settings,
      fcmId: fcmId ?? this.fcmId,
      socialName: socialName ?? this.socialName,
      socialId: socialId ?? this.socialId,
      accountType: accountType ?? this.accountType,
      providerRoles: providerRoles ?? this.providerRoles,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['id']?.toString() ?? '',
      fullName: json['name'] ?? '',
      emailNumber: json['emailNumber'] ?? '',
      email: json['email'] ?? '',
      phone: json['mobile'] ?? '',
      password: json['password'],
      imageUrl: json['photo_profile'] as String?,
      yearsOfExperience: json['yearsOfExperience'] ?? 0,
      professionalLicenseNumber: json['professionalLicenseNumber'] ?? '',
      specialization: json['specialization'] ?? '',
      workplace: json['workplace'] ?? '',
      consultationPrice: (json['consultationPrice'] ?? 0).toDouble(),
      medicalLicenseUrl: json['medicalLicenseUrl'],
      personalIdUrl: json['personalIdUrl'],
      academicCertificatesUrl: json['academicCertificatesUrl'],
      acceptedTerms: json['acceptedTerms'] ?? false,
      isemailVerified: json['isemailVerified'] ?? false,
      accountStatus: json['status'] ?? 'pending',
      countryCode: json['country_code'] ?? '',
      mobileVerifiedAt:
      DateTime.tryParse(json['mobile_verified_at']?.toString() ?? ''),
      gender: json['gender'],
      birthDate: json['birth_date'],
      settings: json['settings'] is Map<String, dynamic>
          ? UserSettings.fromJson(json['settings'])
          : const UserSettings(),
      fcmId: json['fcm_id']?.toString(),
      socialName: json['social_name'],
      socialId: json['social_id']?.toString(),
      accountType: json['account_type'] ?? '',
      providerRoles: (json['provider_roles'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          const [],
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': int.tryParse(uid) ?? uid,
      'name': fullName,
      'emailNumber': emailNumber,
      'email': email,
      'mobile': phone,
      if (password != null) 'password': password,
      if (imageUrl != null) 'photo_profile': imageUrl,
      'yearsOfExperience': yearsOfExperience,
      'professionalLicenseNumber': professionalLicenseNumber,
      'specialization': specialization,
      'workplace': workplace,
      'consultationPrice': consultationPrice,
      'medicalLicenseUrl': medicalLicenseUrl,
      'personalIdUrl': personalIdUrl,
      'academicCertificatesUrl': academicCertificatesUrl,
      'acceptedTerms': acceptedTerms,
      'isemailVerified': isemailVerified,
      'status': accountStatus,
      'country_code': countryCode,
      'mobile_verified_at': mobileVerifiedAt?.toIso8601String(),
      'gender': gender,
      'birth_date': birthDate,
      'settings': settings.toJson(),
      'fcm_id': fcmId,
      'social_name': socialName,
      'social_id': socialId,
      'account_type': accountType,
      'provider_roles': providerRoles,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}