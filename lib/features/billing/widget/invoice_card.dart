// File: lib/features/billing/widgets/invoice_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/invoice_model.dart';
import '../controllers/billing_controller.dart'; // Import controller for DateTimeFormatting extension

class InvoiceCard extends StatelessWidget {
  final InvoiceModel invoice;
  final NumberFormat currencyFormat; // To format currency consistently
  final VoidCallback onTap; // Action when the card is tapped
  final VoidCallback onDelete; // Action for the delete button

  const InvoiceCard({
    Key? key,
    required this.invoice,
    required this.currencyFormat,
    required this.onTap,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Get status text and color using a helper
    final statusInfo = _getStatusInfo(invoice.status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1.5, // Slightly increased elevation
      shadowColor: theme.shadowColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        // Make the whole card tappable
        onTap: onTap, // Navigate to detail view
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Purpose and Status Chip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start, // Align top
                children: [
                  // Purpose (allow wrapping)
                  Expanded(
                    child: Text(
                      invoice.purpose,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 2, // Allow wrapping
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Status Chip
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      // Use status color with low opacity for background
                      color: statusInfo['color']!.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      statusInfo['text']!, // Status text (e.g., PAID, PENDING)
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: statusInfo['color'], // Use status color for text
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Middle Row: Dates (Issue and Due)
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 14, color: theme.colorScheme.secondary),
                  const SizedBox(width: 4),
                  // Use the DateTimeFormatting extension from the controller file
                  Text(
                    'Issued: ${invoice.issueDate.formatDMY()}',
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.secondary),
                  ),
                  // Show Due Date only if it exists
                  if (invoice.dueDate != null) ...[
                    const SizedBox(width: 12),
                    Icon(Icons.timer_outlined,
                        size: 14, color: theme.colorScheme.secondary),
                    const SizedBox(width: 4),
                    Text(
                      'Due: ${invoice.dueDate!.formatDMY()}',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.secondary),
                    ),
                  ]
                ],
              ),
              const Divider(height: 20), // Use Divider for separation

              // Bottom Row: Amounts and Delete Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Use helper to create amount columns
                  _buildAmountColumn('Total', invoice.totalAmount,
                      currencyFormat, theme.colorScheme.onBackground, theme),
                  _buildAmountColumn('Paid', invoice.amountPaid, currencyFormat,
                      AppColors.success, theme),
                  _buildAmountColumn(
                      'Due',
                      invoice.amountDue,
                      currencyFormat,
                      // Use error color if due amount > 0, otherwise success color
                      invoice.amountDue > 0
                          ? AppColors.error
                          : AppColors.success,
                      theme),

                  // Delete Button (subtle)
                  IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.error, size: 22),
                    tooltip: 'Delete Invoice',
                    // Make tap area reasonable without taking too much space
                    padding: const EdgeInsets.all(4), // Minimal padding
                    constraints: const BoxConstraints(), // Remove constraints
                    splashRadius: 20, // Control splash radius
                    onPressed: onDelete, // Call the delete callback
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to create columns for Total, Paid, Due amounts
  Widget _buildAmountColumn(String label, double amount, NumberFormat format,
      Color color, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label (e.g., "Total")
        Text(label,
            style: theme.textTheme.labelSmall
                ?.copyWith(color: theme.colorScheme.secondary)),
        const SizedBox(height: 2),
        // Formatted Amount
        Text(format.format(amount),
            style: theme.textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600, color: color)),
      ],
    );
  }

  // Helper function to get status text and color based on InvoiceStatus enum
  Map<String, dynamic> _getStatusInfo(InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.paid:
        return {'text': 'PAID', 'color': AppColors.success};
      case InvoiceStatus.partiallyPaid:
        return {
          'text': 'PARTIAL',
          'color': AppColors.info
        }; // Use info color for partial
      case InvoiceStatus.cancelled:
        return {
          'text': 'CANCELLED',
          'color': AppColors.textTertiary
        }; // Grey for cancelled
      case InvoiceStatus.pending:
      default:
        // Default to pending, use warning color
        return {'text': 'PENDING', 'color': AppColors.warning};
    }
  }
}
