// lib/data/models/user_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/role_enum.dart';

// --- Nested Models for Organization ---

class UserIdentity {
  final String? fullName;
  final String? fatherName;
  final String? motherName;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? occupation;
  final String? panNumber;
  final String? aadhaarNumber;
  final String? passportNumber;
  final String? drivingLicense;
  final String? voterId;

  UserIdentity({
    this.fullName,
    this.fatherName,
    this.motherName,
    this.dateOfBirth,
    this.gender,
    this.occupation,
    this.panNumber,
    this.aadhaarNumber,
    this.passportNumber,
    this.drivingLicense,
    this.voterId,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'fatherName': fatherName,
        'motherName': motherName,
        'dateOfBirth':
            dateOfBirth != null ? Timestamp.fromDate(dateOfBirth!) : null,
        'gender': gender,
        'occupation': occupation,
        'panNumber': panNumber,
        'aadhaarNumber': aadhaarNumber,
        'passportNumber': passportNumber,
        'drivingLicense': drivingLicense,
        'voterId': voterId,
      };

  factory UserIdentity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return UserIdentity();
    return UserIdentity(
      fullName: json['fullName'] as String?,
      fatherName: json['fatherName'] as String?,
      motherName: json['motherName'] as String?,
      dateOfBirth: (json['dateOfBirth'] as Timestamp?)?.toDate(),
      gender: json['gender'] as String?,
      occupation: json['occupation'] as String?,
      panNumber: json['panNumber'] as String?,
      aadhaarNumber: json['aadhaarNumber'] as String?,
      passportNumber: json['passportNumber'] as String?,
      drivingLicense: json['drivingLicense'] as String?,
      voterId: json['voterId'] as String?,
    );
  }
}

class UserAddress {
  final String? addressLine;
  final String? city;
  final String? district;
  final String? state;
  final String? pinCode;

  UserAddress({
    this.addressLine,
    this.city,
    this.district,
    this.state,
    this.pinCode,
  });

  Map<String, dynamic> toJson() => {
        'addressLine': addressLine,
        'city': city,
        'district': district,
        'state': state,
        'pinCode': pinCode,
      };

  factory UserAddress.fromJson(Map<String, dynamic>? json) {
    if (json == null) return UserAddress();
    return UserAddress(
      addressLine: json['addressLine'] as String?,
      city: json['city'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
      pinCode: json['pinCode'] as String?,
    );
  }
}

class UserContact {
  final String? mobileNumber;
  final String? whatsAppNumber;
  final UserAddress? permanentAddress;
  final UserAddress? currentAddress;

  UserContact({
    this.mobileNumber,
    this.whatsAppNumber,
    this.permanentAddress,
    this.currentAddress,
  });

  Map<String, dynamic> toJson() => {
        'mobileNumber': mobileNumber,
        'whatsAppNumber': whatsAppNumber,
        'permanentAddress': permanentAddress?.toJson(),
        'currentAddress': currentAddress?.toJson(),
      };

  factory UserContact.fromJson(Map<String, dynamic>? json) {
    if (json == null) return UserContact();
    return UserContact(
      mobileNumber: json['mobileNumber'] as String?,
      whatsAppNumber: json['whatsAppNumber'] as String?,
      permanentAddress: UserAddress.fromJson(
          json['permanentAddress'] as Map<String, dynamic>?),
      currentAddress:
          UserAddress.fromJson(json['currentAddress'] as Map<String, dynamic>?),
    );
  }
}

// --- Role-Specific Models ---

class CitizenFinancials {
  final String? bankAccountNumber;
  final String? bankName;
  final String? branchName;
  final String? branchAddress;
  final String? ifscCode;
  final String? annualIncomeRange;
  final bool? isTaxPayer;

  CitizenFinancials({
    this.bankAccountNumber,
    this.bankName,
    this.branchName,
    this.branchAddress,
    this.ifscCode,
    this.annualIncomeRange,
    this.isTaxPayer,
  });

  Map<String, dynamic> toJson() => {
        'bankAccountNumber': bankAccountNumber,
        'bankName': bankName,
        'branchName': branchName,
        'branchAddress': branchAddress,
        'ifscCode': ifscCode,
        'annualIncomeRange': annualIncomeRange,
        'isTaxPayer': isTaxPayer,
      };

  factory CitizenFinancials.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CitizenFinancials();
    return CitizenFinancials(
      bankAccountNumber: json['bankAccountNumber'] as String?,
      bankName: json['bankName'] as String?,
      branchName: json['branchName'] as String?,
      branchAddress: json['branchAddress'] as String?,
      ifscCode: json['ifscCode'] as String?,
      annualIncomeRange: json['annualIncomeRange'] as String?,
      isTaxPayer: json['isTaxPayer'] as bool?,
    );
  }
}

class CitizenFamily {
  final String? spouseName;
  final String? spouseOccupation;
  final List<String>? children; // Storing as simple list of strings

  CitizenFamily({this.spouseName, this.spouseOccupation, this.children});

  Map<String, dynamic> toJson() => {
        'spouseName': spouseName,
        'spouseOccupation': spouseOccupation,
        'children': children,
      };

  factory CitizenFamily.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CitizenFamily();
    return CitizenFamily(
      spouseName: json['spouseName'] as String?,
      spouseOccupation: json['spouseOccupation'] as String?,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}

class CitizenEmployment {
  final String? employerName;
  final String? companyRegNumber;
  final UserAddress? officeAddress;
  final String? designation;
  final String? employeeId;
  final String? yearsOfService;
  final String? income;

  CitizenEmployment({
    this.employerName,
    this.companyRegNumber,
    this.officeAddress,
    this.designation,
    this.employeeId,
    this.yearsOfService,
    this.income,
  });

  Map<String, dynamic> toJson() => {
        'employerName': employerName,
        'companyRegNumber': companyRegNumber,
        'officeAddress': officeAddress?.toJson(),
        'designation': designation,
        'employeeId': employeeId,
        'yearsOfService': yearsOfService,
        'income': income,
      };

  factory CitizenEmployment.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CitizenEmployment();
    return CitizenEmployment(
      employerName: json['employerName'] as String?,
      companyRegNumber: json['companyRegNumber'] as String?,
      officeAddress:
          UserAddress.fromJson(json['officeAddress'] as Map<String, dynamic>?),
      designation: json['designation'] as String?,
      employeeId: json['employeeId'] as String?,
      yearsOfService: json['yearsOfService'] as String?,
      income: json['income'] as String?,
    );
  }
}

class StudentEducation {
  final String? studentId;
  final String? collegeName;
  final UserAddress? collegeAddress;
  final String? universityName;
  final String? courseType;
  final String? currentYear;
  final String? enrollmentNumber;
  final DateTime? expectedGraduation;
  final String? specialization;
  final String? cgpa;

  StudentEducation({
    this.studentId,
    this.collegeName,
    this.collegeAddress,
    this.universityName,
    this.courseType,
    this.currentYear,
    this.enrollmentNumber,
    this.expectedGraduation,
    this.specialization,
    this.cgpa,
  });

  Map<String, dynamic> toJson() => {
        'studentId': studentId,
        'collegeName': collegeName,
        'collegeAddress': collegeAddress?.toJson(),
        'universityName': universityName,
        'courseType': courseType,
        'currentYear': currentYear,
        'enrollmentNumber': enrollmentNumber,
        'expectedGraduation': expectedGraduation != null
            ? Timestamp.fromDate(expectedGraduation!)
            : null,
        'specialization': specialization,
        'cgpa': cgpa,
      };

  factory StudentEducation.fromJson(Map<String, dynamic>? json) {
    if (json == null) return StudentEducation();
    return StudentEducation(
      studentId: json['studentId'] as String?,
      collegeName: json['collegeName'] as String?,
      collegeAddress:
          UserAddress.fromJson(json['collegeAddress'] as Map<String, dynamic>?),
      universityName: json['universityName'] as String?,
      courseType: json['courseType'] as String?,
      currentYear: json['currentYear'] as String?,
      enrollmentNumber: json['enrollmentNumber'] as String?,
      expectedGraduation: (json['expectedGraduation'] as Timestamp?)?.toDate(),
      specialization: json['specialization'] as String?,
      cgpa: json['cgpa'] as String?,
    );
  }
}

class StudentProfessional {
  final String? barCouncilNumber;
  final DateTime? barEnrollmentDate;
  final String? barCouncilState;
  final List<String>? internships; // Simple list of strings
  final List<String>? skills;
  final List<String>? certifications;
  final List<String>? languages;
  final List<String>? practiceAreas;
  final List<String>? careerGoals;

  StudentProfessional({
    this.barCouncilNumber,
    this.barEnrollmentDate,
    this.barCouncilState,
    this.internships,
    this.skills,
    this.certifications,
    this.languages,
    this.practiceAreas,
    this.careerGoals,
  });

  Map<String, dynamic> toJson() => {
        'barCouncilNumber': barCouncilNumber,
        'barEnrollmentDate': barEnrollmentDate != null
            ? Timestamp.fromDate(barEnrollmentDate!)
            : null,
        'barCouncilState': barCouncilState,
        'internships': internships,
        'skills': skills,
        'certifications': certifications,
        'languages': languages,
        'practiceAreas': practiceAreas,
        'careerGoals': careerGoals,
      };

  factory StudentProfessional.fromJson(Map<String, dynamic>? json) {
    if (json == null) return StudentProfessional();
    return StudentProfessional(
      barCouncilNumber: json['barCouncilNumber'] as String?,
      barEnrollmentDate: (json['barEnrollmentDate'] as Timestamp?)?.toDate(),
      barCouncilState: json['barCouncilState'] as String?,
      internships: (json['internships'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      skills:
          (json['skills'] as List<dynamic>?)?.map((e) => e as String).toList(),
      certifications: (json['certifications'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      practiceAreas: (json['practiceAreas'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      careerGoals: (json['careerGoals'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}

class LawyerPractice {
  final UserAddress? officeAddress;
  final String? barCouncilNumber;
  final DateTime? barEnrollmentDate;
  final String? barCouncilState;
  final String? llbUniversity;
  final String? llbYear;
  final String? llmUniversity;
  final String? llmYear;
  final List<String>? otherQualifications;
  final String? yearsInPractice;
  final String? primaryPracticeArea;
  final List<String>? secondaryPracticeAreas;
  final List<String>? courtsOfPractice;
  final List<String>? languages;
  final String? practiceType;

  LawyerPractice({
    this.officeAddress,
    this.barCouncilNumber,
    this.barEnrollmentDate,
    this.barCouncilState,
    this.llbUniversity,
    this.llbYear,
    this.llmUniversity,
    this.llmYear,
    this.otherQualifications,
    this.yearsInPractice,
    this.primaryPracticeArea,
    this.secondaryPracticeAreas,
    this.courtsOfPractice,
    this.languages,
    this.practiceType,
  });

  Map<String, dynamic> toJson() => {
        'officeAddress': officeAddress?.toJson(),
        'barCouncilNumber': barCouncilNumber,
        'barEnrollmentDate': barEnrollmentDate != null
            ? Timestamp.fromDate(barEnrollmentDate!)
            : null,
        'barCouncilState': barCouncilState,
        'llbUniversity': llbUniversity,
        'llbYear': llbYear,
        'llmUniversity': llmUniversity,
        'llmYear': llmYear,
        'otherQualifications': otherQualifications,
        'yearsInPractice': yearsInPractice,
        'primaryPracticeArea': primaryPracticeArea,
        'secondaryPracticeAreas': secondaryPracticeAreas,
        'courtsOfPractice': courtsOfPractice,
        'languages': languages,
        'practiceType': practiceType,
      };

  factory LawyerPractice.fromJson(Map<String, dynamic>? json) {
    if (json == null) return LawyerPractice();
    return LawyerPractice(
      officeAddress:
          UserAddress.fromJson(json['officeAddress'] as Map<String, dynamic>?),
      barCouncilNumber: json['barCouncilNumber'] as String?,
      barEnrollmentDate: (json['barEnrollmentDate'] as Timestamp?)?.toDate(),
      barCouncilState: json['barCouncilState'] as String?,
      llbUniversity: json['llbUniversity'] as String?,
      llbYear: json['llbYear'] as String?,
      llmUniversity: json['llmUniversity'] as String?,
      llmYear: json['llmYear'] as String?,
      otherQualifications: (json['otherQualifications'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      yearsInPractice: json['yearsInPractice'] as String?,
      primaryPracticeArea: json['primaryPracticeArea'] as String?,
      secondaryPracticeAreas: (json['secondaryPracticeAreas'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      courtsOfPractice: (json['courtsOfPractice'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      practiceType: json['practiceType'] as String?,
    );
  }
}

class LawyerFirm {
  final String? firmName;
  final String? firmRegNumber;
  final String? partnersCount;
  final String? associatesCount;
  final String? firmGst;
  final String? firmPan;
  final UserAddress? firmAddress;
  final String? firmWebsite;
  final String? firmEmail;

  LawyerFirm({
    this.firmName,
    this.firmRegNumber,
    this.partnersCount,
    this.associatesCount,
    this.firmGst,
    this.firmPan,
    this.firmAddress,
    this.firmWebsite,
    this.firmEmail,
  });

  Map<String, dynamic> toJson() => {
        'firmName': firmName,
        'firmRegNumber': firmRegNumber,
        'partnersCount': partnersCount,
        'associatesCount': associatesCount,
        'firmGst': firmGst,
        'firmPan': firmPan,
        'firmAddress': firmAddress?.toJson(),
        'firmWebsite': firmWebsite,
        'firmEmail': firmEmail,
      };

  factory LawyerFirm.fromJson(Map<String, dynamic>? json) {
    if (json == null) return LawyerFirm();
    return LawyerFirm(
      firmName: json['firmName'] as String?,
      firmRegNumber: json['firmRegNumber'] as String?,
      partnersCount: json['partnersCount'] as String?,
      associatesCount: json['associatesCount'] as String?,
      firmGst: json['firmGst'] as String?,
      firmPan: json['firmPan'] as String?,
      firmAddress:
          UserAddress.fromJson(json['firmAddress'] as Map<String, dynamic>?),
      firmWebsite: json['firmWebsite'] as String?,
      firmEmail: json['firmEmail'] as String?,
    );
  }
}

class LawyerFinancials {
  final String? bankAccountNumber;
  final String? accountHolderName;
  final String? bankName;
  final String? branchName;
  final String? ifscCode;
  final String? upiId;
  final String? gstNumber;
  final String? gstin;
  final String? profTaxNumber;
  final String? tanNumber;
  final String? serviceTaxReg;
  final String? hourlyRate;
  final String? consultationFee;
  final String? caseFeeRange;
  final String? retainerFee;
  final String? paymentTerms;

  LawyerFinancials({
    this.bankAccountNumber,
    this.accountHolderName,
    this.bankName,
    this.branchName,
    this.ifscCode,
    this.upiId,
    this.gstNumber,
    this.gstin,
    this.profTaxNumber,
    this.tanNumber,
    this.serviceTaxReg,
    this.hourlyRate,
    this.consultationFee,
    this.caseFeeRange,
    this.retainerFee,
    this.paymentTerms,
  });

  Map<String, dynamic> toJson() => {
        'bankAccountNumber': bankAccountNumber,
        'accountHolderName': accountHolderName,
        'bankName': bankName,
        'branchName': branchName,
        'ifscCode': ifscCode,
        'upiId': upiId,
        'gstNumber': gstNumber,
        'gstin': gstin,
        'profTaxNumber': profTaxNumber,
        'tanNumber': tanNumber,
        'serviceTaxReg': serviceTaxReg,
        'hourlyRate': hourlyRate,
        'consultationFee': consultationFee,
        'caseFeeRange': caseFeeRange,
        'retainerFee': retainerFee,
        'paymentTerms': paymentTerms,
      };

  factory LawyerFinancials.fromJson(Map<String, dynamic>? json) {
    if (json == null) return LawyerFinancials();
    return LawyerFinancials(
      bankAccountNumber: json['bankAccountNumber'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
      bankName: json['bankName'] as String?,
      branchName: json['branchName'] as String?,
      ifscCode: json['ifscCode'] as String?,
      upiId: json['upiId'] as String?,
      gstNumber: json['gstNumber'] as String?,
      gstin: json['gstin'] as String?,
      profTaxNumber: json['profTaxNumber'] as String?,
      tanNumber: json['tanNumber'] as String?,
      serviceTaxReg: json['serviceTaxReg'] as String?,
      hourlyRate: json['hourlyRate'] as String?,
      consultationFee: json['consultationFee'] as String?,
      caseFeeRange: json['caseFeeRange'] as String?,
      retainerFee: json['retainerFee'] as String?,
      paymentTerms: json['paymentTerms'] as String?,
    );
  }
}

class LawyerProfessional {
  final String? digitalCertNumber;
  final DateTime? digitalCertValidity;
  final List<String>? eFilingNumbers;
  final String? aorNumber;
  final String? sanadNumber;

  LawyerProfessional({
    this.digitalCertNumber,
    this.digitalCertValidity,
    this.eFilingNumbers,
    this.aorNumber,
    this.sanadNumber,
  });

  Map<String, dynamic> toJson() => {
        'digitalCertNumber': digitalCertNumber,
        'digitalCertValidity': digitalCertValidity != null
            ? Timestamp.fromDate(digitalCertValidity!)
            : null,
        'eFilingNumbers': eFilingNumbers,
        'aorNumber': aorNumber,
        'sanadNumber': sanadNumber,
      };

  factory LawyerProfessional.fromJson(Map<String, dynamic>? json) {
    if (json == null) return LawyerProfessional();
    return LawyerProfessional(
      digitalCertNumber: json['digitalCertNumber'] as String?,
      digitalCertValidity:
          (json['digitalCertValidity'] as Timestamp?)?.toDate(),
      eFilingNumbers: (json['eFilingNumbers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      aorNumber: json['aorNumber'] as String?,
      sanadNumber: json['sanadNumber'] as String?,
    );
  }
}

// --- Main UserModel ---

class UserModel {
  // Common Details
  final String uid;
  final String email;
  final String? displayName;
  final UserRole role;
  final String selectedLanguage;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? profilePhotoUrl;
  final String? signatureImageUrl;
  final UserIdentity? identity;
  final UserContact? contact;

  // Citizen Specific
  final CitizenFinancials? citizenFinancials;
  final CitizenFamily? citizenFamily;
  final CitizenEmployment? citizenEmployment;

  // Student Specific
  final StudentEducation? studentEducation;
  final StudentProfessional? studentProfessional;

  // Lawyer Specific
  final LawyerPractice? lawyerPractice;
  final LawyerFirm? lawyerFirm;
  final LawyerFinancials? lawyerFinancials;
  final LawyerProfessional? lawyerProfessional;

  // Legacy fields (to maintain compatibility with your old model)
  final String? phoneNumber;
  final String? photoUrl;
  final String? barCouncilId;
  final List<String>? specializations;
  final int? experienceYears;
  final String? institutionName;
  final String? courseYear;

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    required this.role,
    this.selectedLanguage = 'en',
    required this.createdAt,
    required this.updatedAt,
    this.profilePhotoUrl,
    this.signatureImageUrl,
    this.identity,
    this.contact,
    // Citizen
    this.citizenFinancials,
    this.citizenFamily,
    this.citizenEmployment,
    // Student
    this.studentEducation,
    this.studentProfessional,
    // Lawyer
    this.lawyerPractice,
    this.lawyerFirm,
    this.lawyerFinancials,
    this.lawyerProfessional,
    // Legacy
    this.phoneNumber,
    this.photoUrl,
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
      'selectedLanguage': selectedLanguage,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'profilePhotoUrl': profilePhotoUrl,
      'signatureImageUrl': signatureImageUrl,
      'identity': identity?.toJson(),
      'contact': contact?.toJson(),
      'citizenFinancials': citizenFinancials?.toJson(),
      'citizenFamily': citizenFamily?.toJson(),
      'citizenEmployment': citizenEmployment?.toJson(),
      'studentEducation': studentEducation?.toJson(),
      'studentProfessional': studentProfessional?.toJson(),
      'lawyerPractice': lawyerPractice?.toJson(),
      'lawyerFirm': lawyerFirm?.toJson(),
      'lawyerFinancials': lawyerFinancials?.toJson(),
      'lawyerProfessional': lawyerProfessional?.toJson(),

      // Legacy
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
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
      selectedLanguage: json['selectedLanguage'] as String? ?? 'en',
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      profilePhotoUrl: json['profilePhotoUrl'] as String?,
      signatureImageUrl: json['signatureImageUrl'] as String?,
      identity:
          UserIdentity.fromJson(json['identity'] as Map<String, dynamic>?),
      contact: UserContact.fromJson(json['contact'] as Map<String, dynamic>?),
      citizenFinancials: CitizenFinancials.fromJson(
          json['citizenFinancials'] as Map<String, dynamic>?),
      citizenFamily: CitizenFamily.fromJson(
          json['citizenFamily'] as Map<String, dynamic>?),
      citizenEmployment: CitizenEmployment.fromJson(
          json['citizenEmployment'] as Map<String, dynamic>?),
      studentEducation: StudentEducation.fromJson(
          json['studentEducation'] as Map<String, dynamic>?),
      studentProfessional: StudentProfessional.fromJson(
          json['studentProfessional'] as Map<String, dynamic>?),
      lawyerPractice: LawyerPractice.fromJson(
          json['lawyerPractice'] as Map<String, dynamic>?),
      lawyerFirm:
          LawyerFirm.fromJson(json['lawyerFirm'] as Map<String, dynamic>?),
      lawyerFinancials: LawyerFinancials.fromJson(
          json['lawyerFinancials'] as Map<String, dynamic>?),
      lawyerProfessional: LawyerProfessional.fromJson(
          json['lawyerProfessional'] as Map<String, dynamic>?),

      // Legacy
      phoneNumber: json['phoneNumber'] as String?,
      photoUrl: json['photoUrl'] as String?,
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
