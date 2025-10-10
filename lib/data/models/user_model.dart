import '../models/role_enum.dart';

class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final UserRole role;
  final String? phoneNumber;
  final String? photoUrl;
  final String selectedLanguage;
  final DateTime createdAt;
  final DateTime updatedAt;

  // Lawyer specific
  final String? barCouncilId;
  final List<String>? specializations;
  final int? experienceYears;

  // Student specific
  final String? institutionName;
  final String? courseYear;

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    required this.role,
    this.phoneNumber,
    this.photoUrl,
    this.selectedLanguage = 'en',
    required this.createdAt,
    required this.updatedAt,
    this.barCouncilId,
    this.specializations,
    this.experienceYears,
    this.institutionName,
    this.courseYear,
  });

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'role': role.name,
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
      'selectedLanguage': selectedLanguage,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'barCouncilId': barCouncilId,
      'specializations': specializations,
      'experienceYears': experienceYears,
      'institutionName': institutionName,
      'courseYear': courseYear,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.citizen,
      ),
      phoneNumber: json['phoneNumber'] as String?,
      photoUrl: json['photoUrl'] as String?,
      selectedLanguage: json['selectedLanguage'] as String? ?? 'en',
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      barCouncilId: json['barCouncilId'] as String?,
      specializations: (json['specializations'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      experienceYears: json['experienceYears'] as int?,
      institutionName: json['institutionName'] as String?,
      courseYear: json['courseYear'] as String?,
    );
  }
}
