// lib/features/profile/controllers/edit_profile_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/role_enum.dart';
import 'package:legal_helper/data/models/user_model.dart';
import 'package:legal_helper/data/repositories/auth_repository.dart';
import 'package:legal_helper/core/services/storage_service.dart';
import 'package:legal_helper/core/services/image_service.dart';
import 'package:legal_helper/features/profile/controllers/profile_controller.dart';

class EditProfileController extends GetxController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();
  final ImageService _imageService = Get.find<ImageService>();

  final formKey = GlobalKey<FormState>();
  final isLoading = true.obs; // Start true to fetch data
  final isSaving = false.obs;
  final isSameAsPermanent = false.obs;

  late Rx<UserRole> userRole = UserRole.citizen.obs;
  UserModel? _currentUser;

  // --- Image URLs ---
  final RxnString profilePhotoUrl = RxnString();
  final RxnString signatureImageUrl = RxnString();

  // --- Text Editing Controllers ---
  // Identity
  final fullNameController = TextEditingController();
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final dobController = TextEditingController();
  final genderController = TextEditingController();
  final occupationController = TextEditingController();
  final panController = TextEditingController();
  final aadhaarController = TextEditingController();
  final passportController = TextEditingController();
  final licenseController = TextEditingController();
  final voterIdController = TextEditingController();

  // Contact
  final mobileController = TextEditingController();
  final whatsappController = TextEditingController();
  final permanentAddressController = TextEditingController();
  final permanentCityController = TextEditingController();
  final permanentDistrictController = TextEditingController();
  final permanentStateController = TextEditingController();
  final permanentPinController = TextEditingController();
  final currentAddressController = TextEditingController();
  final currentCityController = TextEditingController();
  final currentDistrictController = TextEditingController();
  final currentStateController = TextEditingController();
  final currentPinController = TextEditingController();

  // Citizen: Financial
  final bankAccountController = TextEditingController();
  final bankNameController = TextEditingController();
  final branchNameController = TextEditingController();
  final branchAddressController = TextEditingController();
  final ifscController = TextEditingController();
  final incomeRangeController = TextEditingController();
  final isTaxPayer = false.obs;

  // Citizen: Family
  final spouseNameController = TextEditingController();
  final spouseOccupationController = TextEditingController();
  final childrenController = TextEditingController();

  // Citizen: Employment
  final employerNameController = TextEditingController();
  final companyRegController = TextEditingController();
  final officeAddressController = TextEditingController();
  final officeCityController = TextEditingController();
  final officeDistrictController = TextEditingController();
  final officeStateController = TextEditingController();
  final officePinController = TextEditingController();
  final designationController = TextEditingController();
  final employeeIdController = TextEditingController();
  final yearsOfServiceController = TextEditingController();
  final incomeController = TextEditingController();

  // Student: Education
  final studentIdController = TextEditingController();
  final collegeNameController = TextEditingController();
  final collegeAddressController = TextEditingController();
  final collegeCityController = TextEditingController();
  final collegeDistrictController = TextEditingController();
  final collegeStateController = TextEditingController();
  final collegePinController = TextEditingController();
  final universityNameController = TextEditingController();
  final courseTypeController = TextEditingController();
  final currentYearController = TextEditingController();
  final studentEnrollmentController = TextEditingController();
  final gradDateController = TextEditingController();
  final specializationController = TextEditingController();
  final cgpaController = TextEditingController();

  // Student: Professional
  final studentBarNumberController = TextEditingController();
  final studentBarDateController = TextEditingController();
  final studentBarStateController = TextEditingController();
  final internshipsController = TextEditingController();
  final skillsController = TextEditingController();
  final certificationsController = TextEditingController();
  final studentLanguagesController = TextEditingController();
  final practiceAreasController = TextEditingController();
  final careerGoalsController = TextEditingController();

  // Lawyer: Practice
  final officeNoController = TextEditingController();
  final officeBuildingController = TextEditingController();
  final officeStreetController = TextEditingController();
  final officeLocalityController = TextEditingController();
  final officeCityLController = TextEditingController();
  final officeDistrictLController = TextEditingController();
  final officeStateLController = TextEditingController();
  final officePinLController = TextEditingController();
  final barNumberController = TextEditingController();
  final barDateController = TextEditingController();
  final barStateController = TextEditingController();
  final llbUniController = TextEditingController();
  final llbYearController = TextEditingController();
  final llmUniController = TextEditingController();
  final llmYearController = TextEditingController();
  final otherQualificationsController = TextEditingController();
  final practiceYearsController = TextEditingController();
  final primaryPracticeController = TextEditingController();
  final secondaryPracticeController = TextEditingController();
  final courtsController = TextEditingController();
  final lawyerLanguagesController = TextEditingController();
  final practiceTypeController = TextEditingController();

  // Lawyer: Firm
  final firmNameController = TextEditingController();
  final firmRegController = TextEditingController();
  final firmPartnersController = TextEditingController();
  final firmAssociatesController = TextEditingController();
  final firmGstController = TextEditingController();
  final firmPanController = TextEditingController();
  final firmAddressController = TextEditingController();
  final firmCityController = TextEditingController();
  final firmDistrictController = TextEditingController();
  final firmStateController = TextEditingController();
  final firmPinController = TextEditingController();
  final firmWebsiteController = TextEditingController();
  final firmEmailController = TextEditingController();

  // Lawyer: Financials
  final lawyerBankAccountController = TextEditingController();
  final lawyerAccHolderController = TextEditingController();
  final lawyerBankNameController = TextEditingController();
  final lawyerBranchNameController = TextEditingController();
  final lawyerIfscController = TextEditingController();
  final lawyerUpiController = TextEditingController();
  final lawyerGstController = TextEditingController();
  final lawyerGstinController = TextEditingController();
  final lawyerProfTaxController = TextEditingController();
  final lawyerTanController = TextEditingController();
  final lawyerServiceTaxController = TextEditingController();

  // Lawyer: Fee Structure
  final hourlyRateController = TextEditingController();
  final consultationFeeController = TextEditingController();
  final caseFeeController = TextEditingController();
  final retainerFeeController = TextEditingController();
  final paymentTermsController = TextEditingController();

  // Lawyer: Professional
  final dscNumberController = TextEditingController();
  final dscValidityController = TextEditingController();
  final eFilingController = TextEditingController();
  final aorNumberController = TextEditingController();
  final sanadNumberController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _fetchUserData();
    // Add listener for "Same as Permanent Address"
    isSameAsPermanent.listen(_handleSameAsPermanent);
  }

  Future<void> _fetchUserData() async {
    isLoading.value = true;
    try {
      _currentUser = await _authRepository.getCurrentUser();
      if (_currentUser != null) {
        userRole.value = _currentUser!.role;
        _populateFields(_currentUser!);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch profile data: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  void _populateFields(UserModel user) {
    // *** ADDED IMAGE URLS ***
    profilePhotoUrl.value = user.profilePhotoUrl;
    signatureImageUrl.value = user.signatureImageUrl;

    // Populate Identity
    fullNameController.text = user.identity?.fullName ?? user.displayName ?? '';
    fatherNameController.text = user.identity?.fatherName ?? '';
    motherNameController.text = user.identity?.motherName ?? '';
    dobController.text =
        user.identity?.dateOfBirth?.toIso8601String().split('T')[0] ?? '';
    genderController.text = user.identity?.gender ?? '';
    occupationController.text = user.identity?.occupation ?? '';
    panController.text = user.identity?.panNumber ?? '';
    aadhaarController.text = user.identity?.aadhaarNumber ?? '';
    passportController.text = user.identity?.passportNumber ?? '';
    licenseController.text = user.identity?.drivingLicense ?? '';
    voterIdController.text = user.identity?.voterId ?? '';

    // Populate Contact
    mobileController.text =
        user.contact?.mobileNumber ?? user.phoneNumber ?? '';
    whatsappController.text = user.contact?.whatsAppNumber ?? '';
    permanentAddressController.text =
        user.contact?.permanentAddress?.addressLine ?? '';
    permanentCityController.text = user.contact?.permanentAddress?.city ?? '';
    permanentDistrictController.text =
        user.contact?.permanentAddress?.district ?? '';
    permanentStateController.text = user.contact?.permanentAddress?.state ?? '';
    permanentPinController.text = user.contact?.permanentAddress?.pinCode ?? '';
    currentAddressController.text =
        user.contact?.currentAddress?.addressLine ?? '';
    currentCityController.text = user.contact?.currentAddress?.city ?? '';
    currentDistrictController.text =
        user.contact?.currentAddress?.district ?? '';
    currentStateController.text = user.contact?.currentAddress?.state ?? '';
    currentPinController.text = user.contact?.currentAddress?.pinCode ?? '';

    // Populate Role-Specific Fields
    switch (user.role) {
      case UserRole.citizen:
        _populateCitizen(user);
        break;
      case UserRole.student:
        _populateStudent(user);
        break;
      case UserRole.lawyer:
        _populateLawyer(user);
        break;
      default:
        break;
    }
  }

  void _populateCitizen(UserModel user) {
    bankAccountController.text =
        user.citizenFinancials?.bankAccountNumber ?? '';
    bankNameController.text = user.citizenFinancials?.bankName ?? '';
    branchNameController.text = user.citizenFinancials?.branchName ?? '';
    branchAddressController.text = user.citizenFinancials?.branchAddress ?? '';
    ifscController.text = user.citizenFinancials?.ifscCode ?? '';
    incomeRangeController.text =
        user.citizenFinancials?.annualIncomeRange ?? '';
    isTaxPayer.value = user.citizenFinancials?.isTaxPayer ?? false;
    spouseNameController.text = user.citizenFamily?.spouseName ?? '';
    spouseOccupationController.text =
        user.citizenFamily?.spouseOccupation ?? '';
    childrenController.text = user.citizenFamily?.children?.join(', ') ?? '';
    employerNameController.text = user.citizenEmployment?.employerName ?? '';
    companyRegController.text = user.citizenEmployment?.companyRegNumber ?? '';
    officeAddressController.text =
        user.citizenEmployment?.officeAddress?.addressLine ?? '';
    officeCityController.text =
        user.citizenEmployment?.officeAddress?.city ?? '';
    officeDistrictController.text =
        user.citizenEmployment?.officeAddress?.district ?? '';
    officeStateController.text =
        user.citizenEmployment?.officeAddress?.state ?? '';
    officePinController.text =
        user.citizenEmployment?.officeAddress?.pinCode ?? '';
    designationController.text = user.citizenEmployment?.designation ?? '';
    employeeIdController.text = user.citizenEmployment?.employeeId ?? '';
    yearsOfServiceController.text =
        user.citizenEmployment?.yearsOfService ?? '';
    incomeController.text = user.citizenEmployment?.income ?? '';
  }

  void _populateStudent(UserModel user) {
    studentIdController.text = user.studentEducation?.studentId ?? '';
    collegeNameController.text = user.studentEducation?.collegeName ?? '';
    collegeAddressController.text =
        user.studentEducation?.collegeAddress?.addressLine ?? '';
    collegeCityController.text =
        user.studentEducation?.collegeAddress?.city ?? '';
    collegeDistrictController.text =
        user.studentEducation?.collegeAddress?.district ?? '';
    collegeStateController.text =
        user.studentEducation?.collegeAddress?.state ?? '';
    collegePinController.text =
        user.studentEducation?.collegeAddress?.pinCode ?? '';
    universityNameController.text = user.studentEducation?.universityName ?? '';
    courseTypeController.text = user.studentEducation?.courseType ?? '';
    currentYearController.text = user.studentEducation?.currentYear ?? '';
    studentEnrollmentController.text =
        user.studentEducation?.enrollmentNumber ?? '';
    gradDateController.text = user.studentEducation?.expectedGraduation
            ?.toIso8601String()
            .split('T')[0] ??
        '';
    specializationController.text = user.studentEducation?.specialization ?? '';
    cgpaController.text = user.studentEducation?.cgpa ?? '';

    studentBarNumberController.text =
        user.studentProfessional?.barCouncilNumber ?? '';
    studentBarDateController.text = user.studentProfessional?.barEnrollmentDate
            ?.toIso8601String()
            .split('T')[0] ??
        '';
    studentBarStateController.text =
        user.studentProfessional?.barCouncilState ?? '';
    internshipsController.text =
        user.studentProfessional?.internships?.join(', ') ?? '';
    skillsController.text = user.studentProfessional?.skills?.join(', ') ?? '';
    certificationsController.text =
        user.studentProfessional?.certifications?.join(', ') ?? '';
    studentLanguagesController.text =
        user.studentProfessional?.languages?.join(', ') ?? '';
    practiceAreasController.text =
        user.studentProfessional?.practiceAreas?.join(', ') ?? '';
    careerGoalsController.text =
        user.studentProfessional?.careerGoals?.join(', ') ?? '';
  }

  void _populateLawyer(UserModel user) {
    UserAddress? office = user.lawyerPractice?.officeAddress;
    officeNoController.text =
        office?.addressLine ?? ''; // Assuming addressLine is number
    officeBuildingController.text =
        office?.city ?? ''; // Re-using fields, adjust as needed
    officeStreetController.text = office?.district ?? '';
    officeLocalityController.text = office?.state ?? '';
    officeCityLController.text = office?.city ?? '';
    officeDistrictLController.text = office?.district ?? '';
    officeStateLController.text = office?.state ?? '';
    officePinLController.text = office?.pinCode ?? '';

    barNumberController.text = user.lawyerPractice?.barCouncilNumber ?? '';
    barDateController.text = user.lawyerPractice?.barEnrollmentDate
            ?.toIso8601String()
            .split('T')[0] ??
        '';
    barStateController.text = user.lawyerPractice?.barCouncilState ?? '';
    llbUniController.text = user.lawyerPractice?.llbUniversity ?? '';
    llbYearController.text = user.lawyerPractice?.llbYear ?? '';
    llmUniController.text = user.lawyerPractice?.llmUniversity ?? '';
    llmYearController.text = user.lawyerPractice?.llmYear ?? '';
    otherQualificationsController.text =
        user.lawyerPractice?.otherQualifications?.join(', ') ?? '';
    practiceYearsController.text = user.lawyerPractice?.yearsInPractice ?? '';
    primaryPracticeController.text =
        user.lawyerPractice?.primaryPracticeArea ?? '';
    secondaryPracticeController.text =
        user.lawyerPractice?.secondaryPracticeAreas?.join(', ') ?? '';
    courtsController.text =
        user.lawyerPractice?.courtsOfPractice?.join(', ') ?? '';
    lawyerLanguagesController.text =
        user.lawyerPractice?.languages?.join(', ') ?? '';
    practiceTypeController.text = user.lawyerPractice?.practiceType ?? '';

    // Firm Details
    firmNameController.text = user.lawyerFirm?.firmName ?? '';
    firmRegController.text = user.lawyerFirm?.firmRegNumber ?? '';
    firmPartnersController.text = user.lawyerFirm?.partnersCount ?? '';
    firmAssociatesController.text = user.lawyerFirm?.associatesCount ?? '';
    firmGstController.text = user.lawyerFirm?.firmGst ?? '';
    firmPanController.text = user.lawyerFirm?.firmPan ?? '';
    firmAddressController.text =
        user.lawyerFirm?.firmAddress?.addressLine ?? '';
    firmCityController.text = user.lawyerFirm?.firmAddress?.city ?? '';
    firmDistrictController.text = user.lawyerFirm?.firmAddress?.district ?? '';
    firmStateController.text = user.lawyerFirm?.firmAddress?.state ?? '';
    firmPinController.text = user.lawyerFirm?.firmAddress?.pinCode ?? '';
    firmWebsiteController.text = user.lawyerFirm?.firmWebsite ?? '';
    firmEmailController.text = user.lawyerFirm?.firmEmail ?? '';

    // Financials
    lawyerBankAccountController.text =
        user.lawyerFinancials?.bankAccountNumber ?? '';
    lawyerAccHolderController.text =
        user.lawyerFinancials?.accountHolderName ?? '';
    lawyerBankNameController.text = user.lawyerFinancials?.bankName ?? '';
    lawyerBranchNameController.text = user.lawyerFinancials?.branchName ?? '';
    lawyerIfscController.text = user.lawyerFinancials?.ifscCode ?? '';
    lawyerUpiController.text = user.lawyerFinancials?.upiId ?? '';
    lawyerGstController.text = user.lawyerFinancials?.gstNumber ?? '';
    lawyerGstinController.text = user.lawyerFinancials?.gstin ?? '';
    lawyerProfTaxController.text = user.lawyerFinancials?.profTaxNumber ?? '';
    lawyerTanController.text = user.lawyerFinancials?.tanNumber ?? '';
    lawyerServiceTaxController.text =
        user.lawyerFinancials?.serviceTaxReg ?? '';

    // Fee
    hourlyRateController.text = user.lawyerFinancials?.hourlyRate ?? '';
    consultationFeeController.text =
        user.lawyerFinancials?.consultationFee ?? '';
    caseFeeController.text = user.lawyerFinancials?.caseFeeRange ?? '';
    retainerFeeController.text = user.lawyerFinancials?.retainerFee ?? '';
    paymentTermsController.text = user.lawyerFinancials?.paymentTerms ?? '';

    // Professional
    dscNumberController.text = user.lawyerProfessional?.digitalCertNumber ?? '';
    dscValidityController.text = user.lawyerProfessional?.digitalCertValidity
            ?.toIso8601String()
            .split('T')[0] ??
        '';
    eFilingController.text =
        user.lawyerProfessional?.eFilingNumbers?.join(', ') ?? '';
    aorNumberController.text = user.lawyerProfessional?.aorNumber ?? '';
    sanadNumberController.text = user.lawyerProfessional?.sanadNumber ?? '';
  }

  void _handleSameAsPermanent(bool isChecked) {
    if (isChecked) {
      currentAddressController.text = permanentAddressController.text;
      currentCityController.text = permanentCityController.text;
      currentDistrictController.text = permanentDistrictController.text;
      currentStateController.text = permanentStateController.text;
      currentPinController.text = permanentPinController.text;
    } else {
      currentAddressController.clear();
      currentCityController.clear();
      currentDistrictController.clear();
      currentStateController.clear();
      currentPinController.clear();
    }
  }

  // --- *** NEW IMAGE PICKER METHODS *** ---
  Future<void> pickProfileImage() async {
    if (_currentUser == null) return;
    final newUrl = await _imageService.pickAndUploadImage(
      _currentUser!.uid,
      'profile_photo',
    );
    if (newUrl != null) {
      profilePhotoUrl.value = newUrl;
    }
  }

  Future<void> pickSignatureImage() async {
    if (_currentUser == null) return;
    final newUrl = await _imageService.pickAndUploadImage(
      _currentUser!.uid,
      'signature',
    );
    if (newUrl != null) {
      signatureImageUrl.value = newUrl;
    }
  }
  // --- *** END OF NEW METHODS *** ---

  // --- Helper Methods ---
  List<String> _listFromText(String text) {
    if (text.trim().isEmpty) return [];
    return text
        .split(',')
        .map((e) => e.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  DateTime? _dateFromText(String text) {
    return DateTime.tryParse(text);
  }

  // --- Save Profile ---
  Future<void> saveProfile() async {
    if (!formKey.currentState!.validate()) {
      Get.snackbar(
        'Validation Error',
        'Please correct the errors in the form.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
      return;
    }

    if (_currentUser == null) {
      Get.snackbar('Error', 'No user data found. Please restart the app.');
      return;
    }

    isSaving.value = true;
    try {
      // Create updated Identity
      final identity = UserIdentity(
        fullName: fullNameController.text.trim(),
        fatherName: fatherNameController.text.trim(),
        motherName: motherNameController.text.trim(),
        dateOfBirth: _dateFromText(dobController.text.trim()),
        gender: genderController.text.trim(),
        occupation: occupationController.text.trim(),
        panNumber: panController.text.trim(),
        aadhaarNumber: aadhaarController.text.trim(),
        passportNumber: passportController.text.trim(),
        drivingLicense: licenseController.text.trim(),
        voterId: voterIdController.text.trim(),
      );

      // Create updated Contact
      final contact = UserContact(
        mobileNumber: mobileController.text.trim(),
        whatsAppNumber: whatsappController.text.trim(),
        permanentAddress: UserAddress(
          addressLine: permanentAddressController.text.trim(),
          city: permanentCityController.text.trim(),
          district: permanentDistrictController.text.trim(),
          state: permanentStateController.text.trim(),
          pinCode: permanentPinController.text.trim(),
        ),
        currentAddress: UserAddress(
          addressLine: currentAddressController.text.trim(),
          city: currentCityController.text.trim(),
          district: currentDistrictController.text.trim(),
          state: currentStateController.text.trim(),
          pinCode: currentPinController.text.trim(),
        ),
      );

      // Create updated Role-Specific Models
      CitizenFinancials? citizenFinancials;
      CitizenFamily? citizenFamily;
      CitizenEmployment? citizenEmployment;
      StudentEducation? studentEducation;
      StudentProfessional? studentProfessional;
      LawyerPractice? lawyerPractice;
      LawyerFirm? lawyerFirm;
      LawyerFinancials? lawyerFinancials;
      LawyerProfessional? lawyerProfessional;

      if (userRole.value == UserRole.citizen) {
        citizenFinancials = CitizenFinancials(
          bankAccountNumber: bankAccountController.text.trim(),
          bankName: bankNameController.text.trim(),
          branchName: branchNameController.text.trim(),
          branchAddress: branchAddressController.text.trim(),
          ifscCode: ifscController.text.trim(),
          annualIncomeRange: incomeRangeController.text.trim(),
          isTaxPayer: isTaxPayer.value,
        );
        citizenFamily = CitizenFamily(
          spouseName: spouseNameController.text.trim(),
          spouseOccupation: spouseOccupationController.text.trim(),
          children: _listFromText(childrenController.text),
        );
        citizenEmployment = CitizenEmployment(
          employerName: employerNameController.text.trim(),
          companyRegNumber: companyRegController.text.trim(),
          officeAddress: UserAddress(
            addressLine: officeAddressController.text.trim(),
            city: officeCityController.text.trim(),
            district: officeDistrictController.text.trim(),
            state: officeStateController.text.trim(),
            pinCode: officePinController.text.trim(),
          ),
          designation: designationController.text.trim(),
          employeeId: employeeIdController.text.trim(),
          yearsOfService: yearsOfServiceController.text.trim(),
          income: incomeController.text.trim(),
        );
      }

      if (userRole.value == UserRole.student) {
        studentEducation = StudentEducation(
          studentId: studentIdController.text.trim(),
          collegeName: collegeNameController.text.trim(),
          collegeAddress: UserAddress(
            addressLine: collegeAddressController.text.trim(),
            city: collegeCityController.text.trim(),
            district: collegeDistrictController.text.trim(),
            state: collegeStateController.text.trim(),
            pinCode: collegePinController.text.trim(),
          ),
          universityName: universityNameController.text.trim(),
          courseType: courseTypeController.text.trim(),
          currentYear: currentYearController.text.trim(),
          enrollmentNumber: studentEnrollmentController.text.trim(),
          expectedGraduation: _dateFromText(gradDateController.text.trim()),
          specialization: specializationController.text.trim(),
          cgpa: cgpaController.text.trim(),
        );
        studentProfessional = StudentProfessional(
          barCouncilNumber: studentBarNumberController.text.trim(),
          barEnrollmentDate:
              _dateFromText(studentBarDateController.text.trim()),
          barCouncilState: studentBarStateController.text.trim(),
          internships: _listFromText(internshipsController.text),
          skills: _listFromText(skillsController.text),
          certifications: _listFromText(certificationsController.text),
          languages: _listFromText(studentLanguagesController.text),
          practiceAreas: _listFromText(practiceAreasController.text),
          careerGoals: _listFromText(careerGoalsController.text),
        );
      }

      if (userRole.value == UserRole.lawyer) {
        lawyerPractice = LawyerPractice(
          officeAddress: UserAddress(
            addressLine: officeNoController.text.trim(),
            city: officeCityLController.text.trim(),
            district: officeDistrictLController.text.trim(),
            state: officeStateLController.text.trim(),
            pinCode: officePinLController.text.trim(),
          ),
          barCouncilNumber: barNumberController.text.trim(),
          barEnrollmentDate: _dateFromText(barDateController.text.trim()),
          barCouncilState: barStateController.text.trim(),
          llbUniversity: llbUniController.text.trim(),
          llbYear: llbYearController.text.trim(),
          llmUniversity: llmUniController.text.trim(),
          llmYear: llmYearController.text.trim(),
          otherQualifications:
              _listFromText(otherQualificationsController.text),
          yearsInPractice: practiceYearsController.text.trim(),
          primaryPracticeArea: primaryPracticeController.text.trim(),
          secondaryPracticeAreas:
              _listFromText(secondaryPracticeController.text),
          courtsOfPractice: _listFromText(courtsController.text),
          languages: _listFromText(lawyerLanguagesController.text),
          practiceType: practiceTypeController.text.trim(),
        );
        lawyerFirm = LawyerFirm(
          firmName: firmNameController.text.trim(),
          firmRegNumber: firmRegController.text.trim(),
          partnersCount: firmPartnersController.text.trim(),
          associatesCount: firmAssociatesController.text.trim(),
          firmGst: firmGstController.text.trim(),
          firmPan: firmPanController.text.trim(),
          firmAddress: UserAddress(
            addressLine: firmAddressController.text.trim(),
            city: firmCityController.text.trim(),
            district: firmDistrictController.text.trim(),
            state: firmStateController.text.trim(),
            pinCode: firmPinController.text.trim(),
          ),
          firmWebsite: firmWebsiteController.text.trim(),
          firmEmail: firmEmailController.text.trim(),
        );
        lawyerFinancials = LawyerFinancials(
          bankAccountNumber: lawyerBankAccountController.text.trim(),
          accountHolderName: lawyerAccHolderController.text.trim(),
          bankName: lawyerBankNameController.text.trim(),
          branchName: lawyerBranchNameController.text.trim(),
          ifscCode: lawyerIfscController.text.trim(),
          upiId: lawyerUpiController.text.trim(),
          gstNumber: lawyerGstController.text.trim(),
          gstin: lawyerGstinController.text.trim(),
          profTaxNumber: lawyerProfTaxController.text.trim(),
          tanNumber: lawyerTanController.text.trim(),
          serviceTaxReg: lawyerServiceTaxController.text.trim(),
          hourlyRate: hourlyRateController.text.trim(),
          consultationFee: consultationFeeController.text.trim(),
          caseFeeRange: caseFeeController.text.trim(),
          retainerFee: retainerFeeController.text.trim(),
          paymentTerms: paymentTermsController.text.trim(),
        );
        lawyerProfessional = LawyerProfessional(
          digitalCertNumber: dscNumberController.text.trim(),
          digitalCertValidity: _dateFromText(dscValidityController.text.trim()),
          eFilingNumbers: _listFromText(eFilingController.text),
          aorNumber: aorNumberController.text.trim(),
          sanadNumber: sanadNumberController.text.trim(),
        );
      }

      // Rebuild the user model
      final updatedUser = UserModel(
        uid: _currentUser!.uid,
        email: _currentUser!.email,
        displayName: fullNameController.text.trim(), // Update display name
        role: _currentUser!.role,
        selectedLanguage: _currentUser!.selectedLanguage,
        createdAt: _currentUser!.createdAt,
        updatedAt: DateTime.now(), // Update timestamp

        // *** ADD NEW IMAGE URLS TO THE SAVED MODEL ***
        profilePhotoUrl: profilePhotoUrl.value,
        signatureImageUrl: signatureImageUrl.value,

        identity: identity,
        contact: contact,
        citizenFinancials: citizenFinancials,
        citizenFamily: citizenFamily,
        citizenEmployment: citizenEmployment,
        studentEducation: studentEducation,
        studentProfessional: studentProfessional,
        lawyerPractice: lawyerPractice,
        lawyerFirm: lawyerFirm,
        lawyerFinancials: lawyerFinancials,
        lawyerProfessional: lawyerProfessional,
      );

      // Save to Firebase
      await _authRepository.updateProfile(updatedUser);

      // Update local storage display name
      await Get.find<StorageService>()
          .setDisplayName(fullNameController.text.trim());

      // *** UPDATE THE PROFILE SCREEN'S CONTROLLER ***
      // This ensures the profile screen shows the new data without a manual refresh
      if (Get.isRegistered<ProfileController>()) {
        Get.find<ProfileController>().user.value = updatedUser;
      }

      isSaving.value = false;
      Get.back(); // Go back to profile screen
      Get.snackbar(
        'Success',
        'Profile updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
      );
    } catch (e) {
      isSaving.value = false;
      Get.snackbar(
        'Error',
        'Failed to save profile: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // --- *** ADD onClose TO DISPOSE ALL CONTROLLERS *** ---
  @override
  void onClose() {
    // Identity
    fullNameController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    dobController.dispose();
    genderController.dispose();
    occupationController.dispose();
    panController.dispose();
    aadhaarController.dispose();
    passportController.dispose();
    licenseController.dispose();
    voterIdController.dispose();
    // Contact
    mobileController.dispose();
    whatsappController.dispose();
    permanentAddressController.dispose();
    permanentCityController.dispose();
    permanentDistrictController.dispose();
    permanentStateController.dispose();
    permanentPinController.dispose();
    currentAddressController.dispose();
    currentCityController.dispose();
    currentDistrictController.dispose();
    currentStateController.dispose();
    currentPinController.dispose();
    // Citizen: Financial
    bankAccountController.dispose();
    bankNameController.dispose();
    branchNameController.dispose();
    branchAddressController.dispose();
    ifscController.dispose();
    incomeRangeController.dispose();
    // Citizen: Family
    spouseNameController.dispose();
    spouseOccupationController.dispose();
    childrenController.dispose();
    // Citizen: Employment
    employerNameController.dispose();
    companyRegController.dispose();
    officeAddressController.dispose();
    officeCityController.dispose();
    officeDistrictController.dispose();
    officeStateController.dispose();
    officePinController.dispose();
    designationController.dispose();
    employeeIdController.dispose();
    yearsOfServiceController.dispose();
    incomeController.dispose();
    // Student: Education
    studentIdController.dispose();
    collegeNameController.dispose();
    collegeAddressController.dispose();
    collegeCityController.dispose();
    collegeDistrictController.dispose();
    collegeStateController.dispose();
    collegePinController.dispose();
    universityNameController.dispose();
    courseTypeController.dispose();
    currentYearController.dispose();
    studentEnrollmentController.dispose();
    gradDateController.dispose();
    specializationController.dispose();
    cgpaController.dispose();
    // Student: Professional
    studentBarNumberController.dispose();
    studentBarDateController.dispose();
    studentBarStateController.dispose();
    internshipsController.dispose();
    skillsController.dispose();
    certificationsController.dispose();
    studentLanguagesController.dispose();
    practiceAreasController.dispose();
    careerGoalsController.dispose();
    // Lawyer: Practice
    officeNoController.dispose();
    officeBuildingController.dispose();
    officeStreetController.dispose();
    officeLocalityController.dispose();
    officeCityLController.dispose();
    officeDistrictLController.dispose();
    officeStateLController.dispose();
    officePinLController.dispose();
    barNumberController.dispose();
    barDateController.dispose();
    barStateController.dispose();
    llbUniController.dispose();
    llbYearController.dispose();
    llmUniController.dispose();
    llmYearController.dispose();
    otherQualificationsController.dispose();
    practiceYearsController.dispose();
    primaryPracticeController.dispose();
    secondaryPracticeController.dispose();
    courtsController.dispose();
    lawyerLanguagesController.dispose();
    practiceTypeController.dispose();
    // Lawyer: Firm
    firmNameController.dispose();
    firmRegController.dispose();
    firmPartnersController.dispose();
    firmAssociatesController.dispose();
    firmGstController.dispose();
    firmPanController.dispose();
    firmAddressController.dispose();
    firmCityController.dispose();
    firmDistrictController.dispose();
    firmStateController.dispose();
    firmPinController.dispose();
    firmWebsiteController.dispose();
    firmEmailController.dispose();
    // Lawyer: Financials
    lawyerBankAccountController.dispose();
    lawyerAccHolderController.dispose();
    lawyerBankNameController.dispose();
    lawyerBranchNameController.dispose();
    lawyerIfscController.dispose();
    lawyerUpiController.dispose();
    lawyerGstController.dispose();
    lawyerGstinController.dispose();
    lawyerProfTaxController.dispose();
    lawyerTanController.dispose();
    lawyerServiceTaxController.dispose();
    // Lawyer: Fee Structure
    hourlyRateController.dispose();
    consultationFeeController.dispose();
    caseFeeController.dispose();
    retainerFeeController.dispose();
    paymentTermsController.dispose();
    // Lawyer: Professional
    dscNumberController.dispose();
    dscValidityController.dispose();
    eFilingController.dispose();
    aorNumberController.dispose();
    sanadNumberController.dispose();

    super.onClose();
  }
}
