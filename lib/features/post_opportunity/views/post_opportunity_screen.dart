// File: /lib/features/post_opportunity/views/post_opportunity_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // For date formatting
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/core/widgets/auth_widgets.dart'; // Assuming PrimaryButton is here
import 'package:legal_helper/data/models/job_posting_model.dart';
import '../controllers/post_opportunity_controller.dart';

class PostOpportunityScreen extends GetView<PostOpportunityController> {
  const PostOpportunityScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final PostOpportunityController ctrl = Get.put(PostOpportunityController());
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text('Post an Opportunity'),
        backgroundColor: AppColors.primaryBlue, // Or lawyer color
        foregroundColor: AppColors.textWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: ctrl.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Opportunity Details',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // Title
              TextFormField(
                controller: ctrl.titleController,
                decoration: _inputDecoration('Opportunity Title*',
                    'e.g., Legal Intern, Junior Associate'),
                validator: (value) => ctrl.validateRequired(value, 'Title'),
              ),
              const SizedBox(height: 16),

              // Company/Firm Name
              TextFormField(
                controller: ctrl.companyController,
                decoration: _inputDecoration('Your Name / Firm Name*',
                    'e.g., Adv. Priya Sharma, XYZ Law Firm'),
                validator: (value) =>
                    ctrl.validateRequired(value, 'Name/Firm Name'),
              ),
              const SizedBox(height: 16),

              // Description (JD)
              TextFormField(
                controller: ctrl.descriptionController,
                decoration: _inputDecoration('Description / Job Description*',
                    'Responsibilities, requirements, about the role...'),
                maxLines: 5,
                minLines: 3,
                validator: (value) =>
                    ctrl.validateRequired(value, 'Description'),
              ),
              const SizedBox(height: 16),

              // Posting Type (Dropdown)
              Obx(() => DropdownButtonFormField<PostingType>(
                    value: ctrl.selectedPostingType.value,
                    items: PostingType.values.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type.name.capitalizeFirst ??
                            type.name), // Capitalize first letter
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        ctrl.selectedPostingType.value = value;
                      }
                    },
                    decoration: _inputDecoration('Opportunity Type*', ''),
                    validator: (value) =>
                        value == null ? 'Please select a type' : null,
                  )),
              const SizedBox(height: 16),

              // Location Type (Dropdown)
              Obx(() => DropdownButtonFormField<LocationType>(
                    value: ctrl.selectedLocationType.value,
                    items: LocationType.values.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type.name.capitalizeFirst ?? type.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        ctrl.selectedLocationType.value = value;
                      }
                    },
                    decoration: _inputDecoration('Location Type*', ''),
                    validator: (value) =>
                        value == null ? 'Please select location type' : null,
                  )),
              const SizedBox(height: 16),

              // Location (Conditional based on Location Type)
              Obx(() => Visibility(
                    visible:
                        ctrl.selectedLocationType.value != LocationType.remote,
                    child: TextFormField(
                        controller: ctrl.locationController,
                        decoration: _inputDecoration('City/Location*',
                            'e.g., Mumbai, Delhi (Required if not Remote)'),
                        validator: (value) {
                          if (ctrl.selectedLocationType.value !=
                              LocationType.remote) {
                            return ctrl.validateRequired(value, 'Location');
                          }
                          return null; // Not required if remote
                        }),
                  )),
              // Add spacing even if location field is hidden
              if (ctrl.selectedLocationType.value == LocationType.remote)
                const SizedBox(height: 16),

              // Stipend/Salary (Optional)
              TextFormField(
                controller: ctrl.stipendController,
                decoration: _inputDecoration('Stipend / Salary (Optional)',
                    'e.g., ₹10,000/month, Competitive, Unpaid'),
              ),
              const SizedBox(height: 16),

              // Duration (Optional)
              TextFormField(
                controller: ctrl.durationController,
                decoration: _inputDecoration('Duration (Optional)',
                    'e.g., 3 months, Full-time, 6 weeks'),
              ),
              const SizedBox(height: 16),

              // Skills (Optional)
              TextFormField(
                controller: ctrl.skillsController,
                decoration: _inputDecoration('Required Skills (Optional)',
                    'e.g., Legal Research, Drafting, Communication'),
                maxLines: 2,
                minLines: 1,
              ),
              const SizedBox(height: 16),

              // Application Instructions (Optional)
              TextFormField(
                controller: ctrl.applicationInstructionsController,
                decoration: _inputDecoration(
                    'Application Instructions (Optional)',
                    'e.g., Email resume to hr@example.com, Apply via link: ...'),
                maxLines: 2,
                minLines: 1,
              ),
              const SizedBox(height: 16),

              // Application Deadline (Optional)
              Obx(() => ListTile(
                    contentPadding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: theme.dividerColor)),
                    tileColor: theme.colorScheme.surface,
                    leading: const Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Icon(Icons.calendar_today_outlined),
                    ),
                    title: Text(
                      ctrl.selectedDeadline.value == null
                          ? 'Application Deadline (Optional)'
                          : 'Deadline: ${DateFormat('dd MMM yyyy').format(ctrl.selectedDeadline.value!)}',
                      style: TextStyle(
                          color: ctrl.selectedDeadline.value == null
                              ? theme.hintColor
                              : theme.colorScheme.onSurface),
                    ),
                    trailing: ctrl.selectedDeadline.value != null
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () => ctrl.selectedDeadline.value = null,
                          )
                        : null,
                    onTap: () => ctrl.selectDeadline(context),
                  )),
              const SizedBox(height: 30),

              // Submit Button
              Obx(() => PrimaryButton(
                    onPressed: ctrl.isLoading.value ? null : ctrl.submitPosting,
                    isLoading: ctrl.isLoading.value,
                    label: 'Post Opportunity',
                  )),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Helper for consistent Input Decoration
  InputDecoration _inputDecoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      alignLabelWithHint: true, // Good for multiline fields
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
