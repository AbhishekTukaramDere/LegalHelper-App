// File: lib/features/billing/widgets/payment_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/payment_model.dart';
import '../controllers/billing_controller.dart'; // For DateTimeFormatting extension

class PaymentCard extends StatelessWidget {
  final PaymentModel payment;
  final NumberFormat currencyFormat; // To format currency consistently
  final VoidCallback onDelete; // Callback for delete action

  const PaymentCard({
    Key? key,
    required this.payment,
    required this.currencyFormat,
    required this.onDelete, // Require delete callback
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0.8, // Very subtle elevation
      // Use a slightly different shape or border for distinction
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
              color: theme.dividerColor.withOpacity(0.5), width: 0.5)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Status Icon, Title, Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Status Icon and Text
                Row(
                  children: [
                    // Use a payment-related icon
                    const Icon(Icons.check_circle_outline,
                        color: AppColors.success, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Payment Received', // Clear title
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.success),
                    ),
                  ],
                ),
                // Payment Date
                Text(
                  payment.paymentDate.formatDMY(), // Use consistent date format
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.secondary),
                ),
              ],
            ),
            const SizedBox(height: 10), // Increased spacing

            // Middle Row: Amount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start, // Align text nicely
              children: [
                Text(
                  'Amount:',
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.colorScheme.secondary),
                ),
                Text(
                  currencyFormat
                      .format(payment.amount), // Use currency formatter
                  style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface),
                ),
              ],
            ),

            // Optional: Payment Method Row
            if (payment.method != null && payment.method!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Method:',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.secondary),
                    ),
                    Text(
                      payment.method!,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.onSurface),
                    ),
                  ],
                ),
              ),

            // Optional: Notes Section
            if (payment.notes != null && payment.notes!.isNotEmpty) ...[
              const Divider(
                  height: 16, thickness: 0.5), // Add divider if notes exist
              Text(
                'Notes:',
                style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.secondary,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(
                payment.notes!,
                style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.8)),
              ),
            ],

            // Delete Action (subtly placed)
            const Divider(height: 16, thickness: 0.5),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.delete_sweep_outlined,
                    color: AppColors.error, size: 20), // Changed icon
                tooltip: 'Delete Payment Record',
                // Make tap area reasonable
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(),
                splashRadius: 20,
                onPressed: onDelete, // Call the delete callback
              ),
            ),
          ],
        ),
      ),
    );
  }
}
