// File: lib/features/billing/views/add_client_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/core/widgets/auth_widgets.dart'; // Assuming PrimaryButton is here
import '../controllers/billing_controller.dart';

class AddClientScreen extends GetView<BillingController> {
  const AddClientScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Controller should be available via Get.find() as it's marked fenix:true in bindings
    // final BillingController controller = Get.find<BillingController>();

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text('Add New Client'),
        backgroundColor: AppColors.primaryBlue, // Consistent color
        foregroundColor: AppColors.textWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // Wrap content in a Form if using Form validation later
          // key: controller.addClientFormKey, // Optional: Add a form key to controller if needed
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Client Information',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // Client Name (Required)
              TextFormField(
                controller: controller.clientNameController,
                decoration: _inputDecoration(
                    'Client Name*', 'Enter the client\'s full name'),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Client name cannot be empty'
                    : null,
                autovalidateMode: AutovalidateMode
                    .onUserInteraction, // Validate as user types
                textCapitalization:
                    TextCapitalization.words, // Capitalize names
              ),
              const SizedBox(height: 16),

              // Client Email (Optional)
              TextFormField(
                controller: controller.clientEmailController,
                decoration: _inputDecoration(
                    'Email (Optional)', 'Enter client\'s email address'),
                keyboardType: TextInputType.emailAddress,
                // Optional: Add email validation
                validator: (value) {
                  if (value != null &&
                      value.trim().isNotEmpty &&
                      !GetUtils.isEmail(value.trim())) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              const SizedBox(height: 16),

              // Client Phone (Optional)
              TextFormField(
                controller: controller.clientPhoneController,
                decoration: _inputDecoration(
                    'Phone (Optional)', 'Enter client\'s phone number'),
                keyboardType: TextInputType.phone,
                // Optional: Add phone number formatting or validation
              ),
              const SizedBox(height: 16),

              // Client Address (Optional)
              TextFormField(
                controller: controller.clientAddressController,
                decoration: _inputDecoration(
                    'Address (Optional)', 'Enter client\'s address'),
                maxLines: 3, // Allow multiple lines for address
                minLines: 1,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 30),

              // Save Button
              Obx(() => PrimaryButton(
                    // Make button reactive to loading state
                    onPressed: controller.isLoadingDetails.value
                        ? null
                        : controller.addClient, // Disable if loading
                    isLoading: controller
                        .isLoadingDetails.value, // Show loading indicator
                    label: 'Save Client',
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
      floatingLabelBehavior: FloatingLabelBehavior.auto, // Standard behavior
    );
  }
}
