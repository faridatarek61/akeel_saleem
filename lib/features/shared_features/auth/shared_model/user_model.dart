class UserModel {
  // Personal Information
  final String uid;
  final String fullName;
  final String emailNumber;
  final String email;
  final String phone;
  final String? password;
  final String? imageUrl;

  // Professional Information
  final int yearsOfExperience;
  final String professionalLicenseNumber;
  final String specialization;
  final String workplace;
  final double consultationPrice;

  // Uploaded Documents
  final String? medicalLicenseUrl;
  final String? personalIdUrl;
  final String? academicCertificatesUrl;

  // Account Information
  final bool acceptedTerms;
  final bool isemailVerified;
  final String accountStatus;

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
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      fullName: json['fullName'] ?? '',
      emailNumber: json['emailNumber'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      password: json['password'],
      imageUrl: json['imageUrl'] as String?,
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
      accountStatus: json['accountStatus'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'fullName': fullName,
      'emailNumber': emailNumber,
      'email': email,
      'phone': phone,
      if (password != null) 'password': password,
      if (imageUrl != null) 'imageUrl': imageUrl,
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
      'accountStatus': accountStatus,
    };
  }
}