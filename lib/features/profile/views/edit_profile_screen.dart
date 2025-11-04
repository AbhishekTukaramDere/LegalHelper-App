// lib/features/profile/views/edit_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/role_enum.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Controller is initialized in the route binding

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.textWhite,
        actions: [
          Obx(() => controller.isSaving.value
              ? const Padding(
                  padding: EdgeInsets.only(right: 16.0),
                  child: Center(
                      child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ))),
                )
              : IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: controller.saveProfile,
                  tooltip: 'Save Profile',
                )),
        ],
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Common Sections ---

                  // *** NEW IMAGE PICKERS SECTION ***
                  _buildSection("Profile Images", theme, [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Use Obx to rebuild the picker when the URL changes
                        Obx(() => _buildImagePicker(
                              context: context,
                              label: "Profile Photo",
                              imageUrl: controller.profilePhotoUrl.value,
                              onTap: controller.pickProfileImage,
                              isSignature: false,
                            )),
                        Obx(() => _buildImagePicker(
                              context: context,
                              label: "Signature",
                              imageUrl: controller.signatureImageUrl.value,
                              onTap: controller.pickSignatureImage,
                              isSignature: true,
                            )),
                      ],
                    ),
                  ]),
                  // *** END OF NEW SECTION ***

                  _buildSection("Personal Identity", theme, [
                    _buildTextField(
                        controller.fullNameController, 'Full Legal Name',
                        validator: (val) =>
                            controller.validateRequired(val, 'Full Name')),
                    _buildTextField(
                        controller.fatherNameController, "Father's Name"),
                    _buildTextField(
                        controller.motherNameController, "Mother's Name"),
                    _buildTextField(
                        controller.dobController, 'Date of Birth (YYYY-MM-DD)',
                        keyboardType: TextInputType.datetime),
                    _buildTextField(controller.genderController, 'Gender'),
                    _buildTextField(controller.occupationController,
                        'Occupation/Profession'),
                    _buildTextField(controller.panController, 'PAN Number'),
                    _buildTextField(
                        controller.aadhaarController, 'Aadhaar Number',
                        keyboardType: TextInputType.number),
                    _buildTextField(controller.passportController,
                        'Passport Number (Optional)'),
                    _buildTextField(controller.licenseController,
                        'Driving License Number (Optional)'),
                    _buildTextField(controller.voterIdController,
                        'Voter ID Number (Optional)'),
                  ]),

                  _buildSection("Contact Details", theme, [
                    _buildTextField(
                        controller.mobileController, 'Mobile Number',
                        keyboardType: TextInputType.phone),
                    _buildTextField(
                        controller.whatsappController, 'WhatsApp Number',
                        keyboardType: TextInputType.phone),
                  ]),

                  _buildSection("Permanent Address", theme, [
                    _buildTextField(
                        controller.permanentAddressController, 'Address Line'),
                    _buildTextField(controller.permanentCityController, 'City'),
                    _buildTextField(
                        controller.permanentDistrictController, 'District'),
                    _buildTextField(
                        controller.permanentStateController, 'State'),
                    _buildTextField(
                        controller.permanentPinController, 'PIN Code',
                        keyboardType: TextInputType.number),
                  ]),

                  _buildSection("Current/Correspondence Address", theme, [
                    Row(
                      children: [
                        Obx(() => Checkbox(
                              value: controller.isSameAsPermanent.value,
                              onChanged: (val) {
                                controller.isSameAsPermanent.value =
                                    val ?? false;
                              },
                            )),
                        const Text('Same as Permanent Address'),
                      ],
                    ),
                    Obx(() => Visibility(
                          visible: !controller.isSameAsPermanent.value,
                          child: Column(
                            children: [
                              _buildTextField(
                                  controller.currentAddressController,
                                  'Address Line'),
                              _buildTextField(
                                  controller.currentCityController, 'City'),
                              _buildTextField(
                                  controller.currentDistrictController,
                                  'District'),
                              _buildTextField(
                                  controller.currentStateController, 'State'),
                              _buildTextField(
                                  controller.currentPinController, 'PIN Code',
                                  keyboardType: TextInputType.number),
                            ],
                          ),
                        )),
                  ]),

                  // --- Role-Based Sections ---

                  // --- FOR CITIZENS ---
                  Obx(() => Visibility(
                        visible: controller.userRole.value == UserRole.citizen,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSection("Financial Information", theme, [
                              _buildTextField(controller.bankAccountController,
                                  'Bank Account Number',
                                  keyboardType: TextInputType.number),
                              _buildTextField(
                                  controller.bankNameController, 'Bank Name'),
                              _buildTextField(controller.branchNameController,
                                  'Branch Name'),
                              _buildTextField(
                                  controller.branchAddressController,
                                  'Branch Address'),
                              _buildTextField(
                                  controller.ifscController, 'IFSC Code'),
                              _buildTextField(controller.incomeRangeController,
                                  'Annual Income Range'),
                              Obx(() => SwitchListTile(
                                    title: const Text('Income Tax Payer'),
                                    value: controller.isTaxPayer.value,
                                    onChanged: (val) =>
                                        controller.isTaxPayer.value = val,
                                    contentPadding: EdgeInsets.zero,
                                  )),
                            ]),
                            _buildSection("Family Information", theme, [
                              _buildTextField(controller.spouseNameController,
                                  'Spouse Name'),
                              _buildTextField(
                                  controller.spouseOccupationController,
                                  'Spouse Occupation'),
                              _buildTextField(controller.childrenController,
                                  'Children Names & Ages (comma separated)'),
                            ]),
                            _buildSection("Employment Details", theme, [
                              _buildTextField(controller.employerNameController,
                                  'Employer/Business Name'),
                              _buildTextField(controller.companyRegController,
                                  'Company Registration Number'),
                              _buildTextField(
                                  controller.officeAddressController,
                                  'Office Address'),
                              _buildTextField(
                                  controller.officeCityController, 'City'),
                              _buildTextField(
                                  controller.officeDistrictController,
                                  'District'),
                              _buildTextField(
                                  controller.officeStateController, 'State'),
                              _buildTextField(
                                  controller.officePinController, 'PIN Code',
                                  keyboardType: TextInputType.number),
                              _buildTextField(controller.designationController,
                                  'Designation'),
                              _buildTextField(controller.employeeIdController,
                                  'Employee ID'),
                              _buildTextField(
                                  controller.yearsOfServiceController,
                                  'Years of Service'),
                              _buildTextField(controller.incomeController,
                                  'Monthly/Annual Income'),
                            ]),
                          ],
                        ),
                      )),

                  // --- FOR STUDENTS ---
                  Obx(() => Visibility(
                        visible: controller.userRole.value == UserRole.student,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSection("Educational Details", theme, [
                              _buildTextField(controller.studentIdController,
                                  'Student ID/Enrollment Number'),
                              _buildTextField(controller.collegeNameController,
                                  'Law School/College Name'),
                              _buildTextField(
                                  controller.collegeAddressController,
                                  'College Address'),
                              _buildTextField(
                                  controller.collegeCityController, 'City'),
                              _buildTextField(
                                  controller.collegeDistrictController,
                                  'District'),
                              _buildTextField(
                                  controller.collegeStateController, 'State'),
                              _buildTextField(
                                  controller.collegePinController, 'PIN Code',
                                  keyboardType: TextInputType.number),
                              _buildTextField(
                                  controller.universityNameController,
                                  'University Name'),
                              _buildTextField(controller.courseTypeController,
                                  'Course Type (e.g., BA LLB, LLM)'),
                              _buildTextField(controller.currentYearController,
                                  'Current Year of Study'),
                              _buildTextField(
                                  controller.studentEnrollmentController,
                                  'Enrollment/Registration Number'),
                              _buildTextField(controller.gradDateController,
                                  'Expected Graduation Date (YYYY-MM-DD)',
                                  keyboardType: TextInputType.datetime),
                              _buildTextField(
                                  controller.specializationController,
                                  'Specialization (if any)'),
                              _buildTextField(controller.cgpaController,
                                  'Current CGPA/Percentage'),
                            ]),
                            _buildSection(
                                "Bar Council Enrollment (if applicable)",
                                theme, [
                              _buildTextField(
                                  controller.studentBarNumberController,
                                  'Bar Council Enrollment Number'),
                              _buildTextField(
                                  controller.studentBarDateController,
                                  'Date of Enrollment (YYYY-MM-DD)',
                                  keyboardType: TextInputType.datetime),
                              _buildTextField(
                                  controller.studentBarStateController,
                                  'State Bar Council'),
                            ]),
                            _buildSection("Skills & Experience", theme, [
                              _buildTextField(controller.internshipsController,
                                  'Internships (comma separated)'),
                              _buildTextField(controller.skillsController,
                                  'Legal Skills (comma separated)'),
                              _buildTextField(
                                  controller.certificationsController,
                                  'Certifications (comma separated)'),
                              _buildTextField(
                                  controller.studentLanguagesController,
                                  'Language Proficiency (comma separated)'),
                            ]),
                            _buildSection("Career Preferences", theme, [
                              _buildTextField(
                                  controller.practiceAreasController,
                                  'Preferred Practice Area(s) (comma separated)'),
                              _buildTextField(controller.careerGoalsController,
                                  'Career Goal (comma separated)'),
                            ]),
                          ],
                        ),
                      )),

                  // --- FOR LAWYERS ---
                  Obx(() => Visibility(
                        visible: controller.userRole.value == UserRole.lawyer,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSection("Office/Chamber Address", theme, [
                              _buildTextField(controller.officeNoController,
                                  'Office/Chamber Number'),
                              _buildTextField(
                                  controller.officeBuildingController,
                                  'Building Name'),
                              _buildTextField(controller.officeStreetController,
                                  'Street/Road'),
                              _buildTextField(
                                  controller.officeLocalityController,
                                  'Locality'),
                              _buildTextField(
                                  controller.officeCityLController, 'City'),
                              _buildTextField(
                                  controller.officeDistrictLController,
                                  'District'),
                              _buildTextField(
                                  controller.officeStateLController, 'State'),
                              _buildTextField(
                                  controller.officePinLController, 'PIN Code',
                                  keyboardType: TextInputType.number),
                            ]),
                            _buildSection("Professional Credentials", theme, [
                              _buildTextField(controller.barNumberController,
                                  'Bar Council Enrollment Number'),
                              _buildTextField(controller.barDateController,
                                  'Date of Enrollment (YYYY-MM-DD)',
                                  keyboardType: TextInputType.datetime),
                              _buildTextField(controller.barStateController,
                                  'Enrolling Bar Council (State)'),
                              _buildTextField(controller.llbUniController,
                                  'LLB Degree University'),
                              _buildTextField(controller.llbYearController,
                                  'Year of LLB Graduation'),
                              _buildTextField(controller.llmUniController,
                                  'LLM Degree (if applicable)'),
                              _buildTextField(controller.llmYearController,
                                  'LLM University & Year'),
                              _buildTextField(
                                  controller.otherQualificationsController,
                                  'Other Qualifications (comma separated)'),
                            ]),
                            _buildSection("Practice Information", theme, [
                              _buildTextField(
                                  controller.practiceYearsController,
                                  'Years in Practice'),
                              _buildTextField(
                                  controller.primaryPracticeController,
                                  'Primary Practice Area'),
                              _buildTextField(
                                  controller.secondaryPracticeController,
                                  'Secondary Practice Area(s) (comma separated)'),
                              _buildTextField(controller.courtsController,
                                  'Courts of Practice (comma separated)'),
                              _buildTextField(
                                  controller.lawyerLanguagesController,
                                  'Languages Known (comma separated)'),
                              _buildTextField(controller.practiceTypeController,
                                  'Type of Practice (Solo/Firm/Associate)'),
                            ]),
                            _buildSection(
                                "Law Firm Details (if applicable)", theme, [
                              _buildTextField(controller.firmNameController,
                                  'Law Firm Name'),
                              _buildTextField(controller.firmRegController,
                                  'Firm Registration Number'),
                              _buildTextField(controller.firmPartnersController,
                                  'Number of Partners'),
                              _buildTextField(
                                  controller.firmAssociatesController,
                                  'Number of Associates'),
                              _buildTextField(controller.firmGstController,
                                  'Firm GST Number'),
                              _buildTextField(
                                  controller.firmPanController, 'Firm PAN'),
                              _buildTextField(controller.firmAddressController,
                                  'Firm Address'),
                              _buildTextField(
                                  controller.firmCityController, 'City'),
                              _buildTextField(controller.firmDistrictController,
                                  'District'),
                              _buildTextField(
                                  controller.firmStateController, 'State'),
                              _buildTextField(
                                  controller.firmPinController, 'PIN Code',
                                  keyboardType: TextInputType.number),
                              _buildTextField(controller.firmWebsiteController,
                                  'Firm Website'),
                              _buildTextField(
                                  controller.firmEmailController, 'Firm Email',
                                  keyboardType: TextInputType.emailAddress),
                            ]),
                            _buildSection("Banking & Tax Details", theme, [
                              _buildTextField(
                                  controller.lawyerBankAccountController,
                                  'Professional Bank Account Number'),
                              _buildTextField(
                                  controller.lawyerAccHolderController,
                                  'Account Holder Name'),
                              _buildTextField(
                                  controller.lawyerBankNameController,
                                  'Bank Name'),
                              _buildTextField(
                                  controller.lawyerBranchNameController,
                                  'Branch Name'),
                              _buildTextField(
                                  controller.lawyerIfscController, 'IFSC Code'),
                              _buildTextField(
                                  controller.lawyerUpiController, 'UPI ID'),
                              _buildTextField(controller.lawyerGstController,
                                  'GST Registration Number'),
                              _buildTextField(
                                  controller.lawyerGstinController, 'GSTIN'),
                              _buildTextField(
                                  controller.lawyerProfTaxController,
                                  'Professional Tax Number'),
                              _buildTextField(
                                  controller.lawyerTanController, 'TAN Number'),
                              _buildTextField(
                                  controller.lawyerServiceTaxController,
                                  'Service Tax Registration'),
                            ]),
                            _buildSection("Fee Structure", theme, [
                              _buildTextField(controller.hourlyRateController,
                                  'Hourly Rate'),
                              _buildTextField(
                                  controller.consultationFeeController,
                                  'Consultation Fee'),
                              _buildTextField(controller.caseFeeController,
                                  'Case-based Fee Range'),
                              _buildTextField(controller.retainerFeeController,
                                  'Retainer Fee'),
                              _buildTextField(controller.paymentTermsController,
                                  'Payment Terms'),
                            ]),
                            _buildSection(
                                "Professional Certifications", theme, [
                              _buildTextField(controller.dscNumberController,
                                  'Digital Signature Certificate Number'),
                              _buildTextField(controller.dscValidityController,
                                  'Validity Period (YYYY-MM-DD)',
                                  keyboardType: TextInputType.datetime),
                              _buildTextField(controller.eFilingController,
                                  'e-Filing Registration Numbers (comma separated)'),
                              _buildTextField(controller.aorNumberController,
                                  'Advocate-on-Record Number (if applicable)'),
                              _buildTextField(controller.sanadNumberController,
                                  'Sanad Number (if applicable)'),
                            ]),
                          ],
                        ),
                      )),

                  const SizedBox(height: 32),
                  // Save Button
                  Obx(() => ElevatedButton.icon(
                        onPressed: controller.isSaving.value
                            ? null
                            : controller.saveProfile,
                        icon: controller.isSaving.value
                            ? Container(
                                width: 20,
                                height: 20,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.save),
                        label: Text(controller.isSaving.value
                            ? 'Saving...'
                            : 'Save Changes'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                        ),
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper widget to build a section with a title
  Widget _buildSection(String title, ThemeData theme, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24.0, bottom: 12.0),
          child: Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ...children,
      ],
    );
  }

  // --- *** NEW WIDGET *** ---
  // Helper widget for picking images
  Widget _buildImagePicker({
    required BuildContext context,
    required String label,
    required String? imageUrl,
    required VoidCallback onTap,
    required bool isSignature,
  }) {
    final theme = Theme.of(context);
    Widget imageWidget;

    if (imageUrl != null) {
      // If we have an image URL, display it
      imageWidget = Image.network(
        imageUrl,
        fit: isSignature ? BoxFit.contain : BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          return progress == null
              ? child
              : const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (context, error, stack) {
          return Icon(
            isSignature ? Icons.draw_outlined : Icons.person_outline,
            size: 40,
            color: theme.colorScheme.secondary,
          );
        },
      );
    } else {
      // Placeholder
      imageWidget = Icon(
        isSignature ? Icons.draw_outlined : Icons.person_outline,
        size: 40,
        color: theme.colorScheme.secondary,
      );
    }

    return Column(
      children: [
        Text(label, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: isSignature
              ? Container(
                  width: 150,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.dividerColor),
                    borderRadius: BorderRadius.circular(8),
                    color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: imageWidget,
                  ),
                )
              : CircleAvatar(
                  radius: 50,
                  backgroundColor:
                      theme.colorScheme.surfaceVariant.withOpacity(0.3),
                  backgroundImage: (imageUrl != null
                      ? NetworkImage(imageUrl)
                      : null) as ImageProvider?,
                  child: imageUrl == null ? imageWidget : null,
                ),
        ),
        TextButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.camera_alt_outlined, size: 16),
          label: const Text('Change'),
        )
      ],
    );
  }
  // --- *** END OF NEW WIDGET *** ---

  // Helper widget to reduce text field boilerplate
  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Enter $label',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}
