// File: lib/features/billing/views/add_payment_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/core/widgets/auth_widgets.dart'; // Assuming PrimaryButton is here
import '../controllers/billing_controller.dart';

class AddPaymentScreen extends GetView<BillingController> {
  const AddPaymentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Get the invoice for which payment is being added (should be set in controller)
    final invoice = controller.selectedInvoice.value;
    final currencyFormat =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

    // Error handling if invoice context is missing
    if (invoice == null) {
      // Schedule navigation back after the build is complete
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.back(); // Go back immediately
        Get.snackbar('Error',
            'Invoice context not found. Please select an invoice first.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      });
      // Return an empty scaffold while navigating back
      return const Scaffold(
          body: Center(child: Text("Error: No invoice selected.")));
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text('Record Payment'),
        backgroundColor: AppColors.primaryBlue, // Consistent color
        foregroundColor: AppColors.textWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // Wrap in Form for validation
          // key: controller.addPaymentFormKey, // Optional: Add form key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Invoice Summary Card
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 24), // Increased margin
                decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: theme.dividerColor.withOpacity(0.7))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('For: ${invoice.clientName}',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('Invoice: ${invoice.purpose}',
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: theme.colorScheme.secondary)),
                    const Divider(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total:', style: theme.textTheme.bodyMedium),
                        Text(currencyFormat.format(invoice.totalAmount),
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w500)),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Paid:',
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(color: AppColors.success)),
                        Text(currencyFormat.format(invoice.amountPaid),
                            style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.success)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Due:',
                            style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.error)),
                        Text(currencyFormat.format(invoice.amountDue),
                            style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.error)),
                      ],
                    ),
                  ],
                ),
              ),

              Text('Payment Details',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // Payment Amount (Required)
              TextFormField(
                controller: controller.paymentAmountController,
                decoration: _inputDecoration(
                    'Payment Amount (₹)*', 'Enter amount received'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Amount cannot be empty';
                  final amount = double.tryParse(value.trim());
                  if (amount == null || amount <= 0)
                    return 'Enter a valid positive amount';
                  // Optional: Warn if amount exceeds due, but allow it (handled in controller)
                  // if (amount > invoice.amountDue) return 'Amount exceeds amount due';
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              const SizedBox(height: 16),

              // Payment Date (Required) - Date Picker Tile
              Obx(() => ListTile(
                    contentPadding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: theme.dividerColor)),
                    tileColor: theme.colorScheme.surface,
                    leading: const Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child:
                          Icon(Icons.calendar_month_outlined), // Outlined icon
                    ),
                    title: Text(
                        'Payment Date: ${DateFormat('dd MMM yyyy').format(controller.paymentDate.value)}', // Format date
                        style: theme
                            .textTheme.bodyLarge // Make text slightly larger
                        ),
                    trailing: const Icon(Icons.edit_calendar_outlined,
                        color: Colors.grey), // Indicate editable
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: controller.paymentDate.value,
                        firstDate:
                            DateTime(2020), // Allow selection from the past
                        lastDate: DateTime
                            .now(), // Payment date cannot be in the future
                      );
                      if (picked != null) {
                        controller.paymentDate.value =
                            picked; // Update controller state
                      }
                    },
                  )),
              const SizedBox(height: 16),

              // Payment Method (Optional)
              TextFormField(
                controller: controller.paymentMethodController,
                decoration: _inputDecoration('Payment Method (Optional)',
                    'e.g., Cash, Bank Transfer, UPI, Cheque'),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 16),

              // Notes (Optional)
              TextFormField(
                controller: controller.paymentNotesController,
                decoration: _inputDecoration(
                    'Notes (Optional)', 'Add any reference number or details'),
                maxLines: 3, // Allow more lines for notes
                minLines: 1,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 30),

              // Save Button
              Obx(() => PrimaryButton(
                    // Make button reactive
                    onPressed: controller.isLoadingDetails.value
                        ? null
                        : controller.addPayment, // Disable if loading
                    isLoading: controller
                        .isLoadingDetails.value, // Show loading indicator
                    label: 'Record Payment',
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
      alignLabelWithHint: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      floatingLabelBehavior: FloatingLabelBehavior.auto,
    );
  }
}
