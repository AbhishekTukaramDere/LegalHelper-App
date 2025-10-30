// File: lib/features/billing/views/add_invoice_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // For date formatting
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/core/widgets/auth_widgets.dart'; // Assuming PrimaryButton is here
import 'package:legal_helper/data/models/client_model.dart';
import '../controllers/billing_controller.dart';

class AddInvoiceScreen extends GetView<BillingController> {
  const AddInvoiceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Controller should be available via Get.find()
    // final BillingController controller = Get.find<BillingController>();

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text('Add New Invoice'),
        backgroundColor: AppColors.primaryBlue, // Consistent color
        foregroundColor: AppColors.textWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // Wrap in Form for validation
          // key: controller.addInvoiceFormKey, // Optional: Add form key to controller
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Invoice Details',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // Client Selection (Dropdown or pre-filled label)
              Obx(() {
                final preSelectedClient =
                    controller.invoiceSelectedClient.value;
                if (preSelectedClient != null) {
                  // If client is pre-selected (e.g., coming from client detail page)
                  // Display name in a non-editable field look-alike
                  return InputDecorator(
                    decoration: _inputDecoration('Client*', '').copyWith(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 15)),
                    child: Text(
                      preSelectedClient.name,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                  );
                } else {
                  // If no client pre-selected, show a searchable dropdown
                  if (controller.clients.isEmpty) {
                    return InputDecorator(
                      decoration: _inputDecoration('Client*', '').copyWith(
                        errorText: 'Add clients first', // Indicate the issue
                      ),
                      child: const Text('No clients available',
                          style: TextStyle(color: Colors.grey)),
                    );
                  }
                  // Use DropdownButtonFormField for selection
                  return DropdownButtonFormField<ClientModel>(
                    value: null, // Start with no selection
                    items: controller.clients.map((client) {
                      return DropdownMenuItem(
                        value: client,
                        child:
                            Text(client.name, overflow: TextOverflow.ellipsis),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        controller.invoiceSelectedClient.value =
                            value; // Update controller state
                      }
                    },
                    decoration: _inputDecoration('Select Client*', ''),
                    validator: (value) => value == null
                        ? 'Please select a client'
                        : null, // Required field
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    isExpanded: true, // Make dropdown take full width
                  );
                }
              }),

              const SizedBox(height: 16),

              // Purpose (Required)
              TextFormField(
                controller: controller.invoicePurposeController,
                decoration: _inputDecoration(
                    'Purpose*', 'e.g., Consultation Fee, Document Drafting'),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Purpose cannot be empty'
                    : null,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),

              // Total Amount (Required)
              TextFormField(
                controller: controller.invoiceAmountController,
                decoration: _inputDecoration(
                    'Total Amount (₹)*', 'Enter the total billable amount'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Amount cannot be empty';
                  final amount = double.tryParse(value.trim());
                  if (amount == null || amount <= 0)
                    return 'Enter a valid positive amount';
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              const SizedBox(height: 16),

              // Due Date (Optional) - Date Picker Tile
              Obx(() => ListTile(
                    contentPadding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: theme.dividerColor)),
                    tileColor: theme.colorScheme.surface,
                    leading: const Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Icon(
                          Icons.calendar_month_outlined), // Use outlined icon
                    ),
                    title: Text(
                      controller.invoiceDueDate.value == null
                          ? 'Select Due Date (Optional)'
                          : 'Due: ${DateFormat('dd MMM yyyy').format(controller.invoiceDueDate.value!)}', // Format date clearly
                      style: TextStyle(
                          color: controller.invoiceDueDate.value == null
                              ? theme
                                  .hintColor // Use hint color when no date is selected
                              : theme.colorScheme.onSurface),
                    ),
                    // Add a clear button if a date is selected
                    trailing: controller.invoiceDueDate.value != null
                        ? IconButton(
                            icon: const Icon(Icons.clear,
                                size: 20, color: Colors.grey),
                            tooltip: 'Clear Date',
                            onPressed: () => controller.invoiceDueDate.value =
                                null, // Clear the date
                          )
                        : const Icon(Icons.chevron_right,
                            color: Colors.grey), // Indicate tappable
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: controller.invoiceDueDate.value ??
                            DateTime.now().add(const Duration(
                                days: 14)), // Default to 14 days from now
                        firstDate: DateTime
                            .now(), // Due date should be today or in the future
                        lastDate: DateTime.now().add(const Duration(
                            days: 365 * 5)), // Allow up to 5 years
                      );
                      if (picked != null) {
                        controller.invoiceDueDate.value =
                            picked; // Update controller state
                      }
                    },
                  )),
              const SizedBox(height: 16),

              // Notes (Optional)
              TextFormField(
                controller: controller.invoiceNotesController,
                decoration: _inputDecoration('Notes (Optional)',
                    'Add any additional details, terms, or bank info'),
                maxLines: 4, // Allow more lines for notes
                minLines: 2,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 30),

              // Save Button
              Obx(() => PrimaryButton(
                    onPressed: controller.isLoadingDetails.value
                        ? null
                        : controller.addInvoice, // Disable if loading
                    isLoading: controller
                        .isLoadingDetails.value, // Show loading indicator
                    label: 'Save Invoice',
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
