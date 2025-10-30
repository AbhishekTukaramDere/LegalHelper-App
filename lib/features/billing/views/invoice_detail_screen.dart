// File: lib/features/billing/views/invoice_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/payment_model.dart'; // Import PaymentModel
import 'package:legal_helper/data/models/invoice_model.dart'; // Import InvoiceModel (for InvoiceStatus)
import 'package:legal_helper/features/billing/widget/payment_card.dart';
import '../controllers/billing_controller.dart';

class InvoiceDetailScreen extends GetView<BillingController> {
  const InvoiceDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Get the currently selected invoice from the controller
    final invoice = controller.selectedInvoice.value;
    // Currency formatter
    final currencyFormat =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

    // Handle null invoice case gracefully
    if (invoice == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.back();
        Get.snackbar('Error', 'Could not load invoice details.',
            snackPosition: SnackPosition.BOTTOM);
      });
      return const Scaffold(body: Center(child: Text("Loading invoice...")));
    }

    // Get status info for display
    final statusInfo = _getStatusInfo(invoice.status);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        // Display shortened Invoice ID or Purpose in title
        title: Text('Invoice: ${invoice.purpose}',
            overflow: TextOverflow.ellipsis),
        backgroundColor: AppColors.primaryBlue, // Consistent color
        foregroundColor: AppColors.textWhite,
        actions: [
          // Button to add a payment for THIS invoice
          IconButton(
            tooltip: 'Add Payment',
            onPressed: () => controller
                .goToAddPayment(invoice), // Pass current invoice context
            icon: const Icon(Icons.payment_outlined), // Use outlined icon
          ),
          // Button to delete THIS invoice
          IconButton(
            tooltip: 'Delete Invoice',
            onPressed: () => controller.deleteInvoiceWithConfirmation(invoice),
            icon: const Icon(Icons.delete_outline),
          ),
          // Optional: Edit Invoice Button
          // IconButton(
          //     tooltip: 'Edit Invoice',
          //     onPressed: () { /* Navigate to Edit Invoice Screen */ },
          //     icon: const Icon(Icons.edit_outlined),
          // ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Invoice Details Header ---
          Container(
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.surface, // Use surface color
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Client and Purpose
                Text('Client: ${invoice.clientName}',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text('Purpose: ${invoice.purpose}',
                    style: theme.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),

                // Dates and Status Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDateRow(
                            'Issued:', invoice.issueDate.formatLong(), theme),
                        if (invoice.dueDate != null)
                          _buildDateRow(
                              'Due:', invoice.dueDate!.formatLong(), theme),
                      ],
                    ),
                    // Status Chip
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: statusInfo['color']!.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        statusInfo['text']!,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: statusInfo['color'],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Amount Details
                _buildAmountRow('Total Amount:', invoice.totalAmount,
                    currencyFormat, theme.colorScheme.onSurface, theme),
                _buildAmountRow('Amount Paid:', invoice.amountPaid,
                    currencyFormat, AppColors.success, theme),
                const Divider(height: 16, thickness: 1.0),
                _buildAmountRow(
                    'Amount Due:',
                    invoice.amountDue,
                    currencyFormat,
                    invoice.amountDue > 0 ? AppColors.error : AppColors.success,
                    theme,
                    isBold: true,
                    fontSize: 16.0), // Larger font for due amount

                // Notes section
                if (invoice.notes != null && invoice.notes!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text('Notes:',
                      style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.secondary,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text(invoice.notes!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.8))),
                ]
              ],
            ),
          ),

          // --- Payments Section Header ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Payment History', // More descriptive header
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                // Button to add payment, alternative to AppBar action
                // TextButton.icon(
                //     onPressed: () => controller.goToAddPayment(invoice),
                //     icon: const Icon(Icons.add, size: 18),
                //     label: const Text('Add Payment'),
                // )
              ],
            ),
          ),

          // --- Payments List ---
          Expanded(
            child: Obx(() {
              // Rebuild list when payments change
              // Get payments specifically for the current invoice
              final payments = controller.currentInvoicePayments;

              if (controller.isLoadingDetails.value && payments.isEmpty) {
                // Show loader only when loading and list is empty
                return const Center(child: CircularProgressIndicator());
              }
              if (payments.isEmpty) {
                // Show empty state for payments
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.money_off_csred_outlined,
                            size: 60,
                            color:
                                theme.colorScheme.secondary.withOpacity(0.5)),
                        const SizedBox(height: 16),
                        Text(
                          'No payments have been recorded for this invoice yet.',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.secondary),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        // Button to add the first payment
                        TextButton.icon(
                          icon: const Icon(Icons.payment_outlined),
                          label: const Text('Record First Payment'),
                          onPressed: () => controller.goToAddPayment(invoice),
                        )
                      ],
                    ),
                  ),
                );
              }

              // Display list of payments using PaymentCard
              return ListView.builder(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                itemCount: payments.length,
                itemBuilder: (context, index) {
                  final payment = payments[index];
                  return PaymentCard(
                    payment: payment,
                    currencyFormat: currencyFormat, // Pass formatter
                    onDelete: () => controller.deletePaymentWithConfirmation(
                        payment), // Add delete action
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // Helper widget for displaying date rows
  Widget _buildDateRow(String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Text(label,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.secondary)),
          const SizedBox(width: 8),
          Text(value, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }

  // Helper widget for displaying amount rows (Total, Paid, Due)
  Widget _buildAmountRow(String label, double amount, NumberFormat format,
      Color color, ThemeData theme,
      {bool isBold = false, double fontSize = 14.0}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0), // Adjust spacing
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.secondary,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(format.format(amount),
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                color: color,
                fontSize: fontSize, // Allow custom font size
              )),
        ],
      ),
    );
  }

  // Helper to get display text and color based on InvoiceStatus
  Map<String, dynamic> _getStatusInfo(InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.paid:
        return {'text': 'PAID', 'color': AppColors.success};
      case InvoiceStatus.partiallyPaid:
        return {'text': 'PARTIALLY PAID', 'color': AppColors.info};
      case InvoiceStatus.cancelled:
        return {'text': 'CANCELLED', 'color': AppColors.textTertiary};
      case InvoiceStatus.pending:
      default:
        return {'text': 'PENDING', 'color': AppColors.warning};
    }
  }
}
