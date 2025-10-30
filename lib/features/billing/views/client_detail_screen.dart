// File: lib/features/billing/views/client_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:legal_helper/features/billing/widget/invoice_card.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/invoice_model.dart'; // Import InvoiceModel
import '../controllers/billing_controller.dart';
// Import the InvoiceCard widget

class ClientDetailScreen extends GetView<BillingController> {
  const ClientDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Get the selected client from the controller
    final client = controller.selectedClient.value;
    // Currency formatter
    final currencyFormat =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

    // Handle null client case gracefully
    if (client == null) {
      // Navigate back if client data is missing
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.back();
        Get.snackbar('Error', 'Client details could not be loaded.',
            snackPosition: SnackPosition.BOTTOM);
      });
      return const Scaffold(body: Center(child: Text("Loading client...")));
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: Text(client.name,
            overflow: TextOverflow.ellipsis), // Client name in title
        backgroundColor: AppColors.primaryBlue, // Consistent color
        foregroundColor: AppColors.textWhite,
        actions: [
          // Button to add a new invoice specifically for this client
          IconButton(
            tooltip: 'Add Invoice for ${client.name}',
            onPressed: () => controller.goToAddInvoice(
                client: client), // Pass client context
            icon: const Icon(Icons.add_card_outlined),
          ),
          // Optional: Add Edit Client button
          // IconButton(
          //     tooltip: 'Edit Client',
          //     onPressed: () { /* Navigate to Edit Client Screen */ },
          //     icon: const Icon(Icons.edit_outlined),
          // ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Client Info Header ---
          Container(
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.surface, // Use surface color
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // Align items vertically
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                      foregroundColor: AppColors.primaryBlue,
                      child: Text(
                        client.name.isNotEmpty
                            ? client.name[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Name and Contact
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(client.name,
                              style: theme.textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          // Display phone if available
                          if (client.phone != null && client.phone!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2.0),
                              child: Text(client.phone!,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.secondary)),
                            ),
                          // Display email if available
                          if (client.email != null && client.email!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2.0),
                              child: Text(client.email!,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.secondary)),
                            ),
                        ],
                      ),
                    ),
                    // Display current pending balance for this client
                    Obx(() {
                      // Make balance reactive
                      final balance =
                          controller.clientBalances[client.id] ?? 0.0;
                      bool hasPending = balance > 0;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            currencyFormat.format(balance),
                            style: TextStyle(
                              fontSize: 18, // Slightly larger balance
                              fontWeight: FontWeight.bold,
                              color: hasPending
                                  ? AppColors.error
                                  : AppColors.success,
                            ),
                          ),
                          Text(
                            hasPending ? 'Pending' : 'Settled',
                            style: TextStyle(
                              fontSize: 12, // Smaller status text
                              color: hasPending
                                  ? AppColors.error
                                  : AppColors.success,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    })
                  ],
                ),
                // Display address if available
                if (client.address != null && client.address!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 2.0), // Align icon better
                        child: Icon(Icons.location_on_outlined,
                            size: 16, color: theme.colorScheme.secondary),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                          child: Text(client.address!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.secondary))),
                    ],
                  ),
                ]
              ],
            ),
          ),

          // --- Invoices Section Header ---
          Padding(
            padding: const EdgeInsets.fromLTRB(
                16, 20, 16, 8), // Increased top padding
            child: Text(
              'Invoice History', // More descriptive header
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),

          // --- Invoice List for this Client ---
          Expanded(
            child: Obx(() {
              // Rebuild list when invoices change
              // Get the invoices specifically for the currently selected client
              final invoices = controller.currentClientInvoices;

              // Optional: Check loading state if needed for initial load
              // if (controller.isLoadingDetails.value && invoices.isEmpty) {
              //   return const Center(child: CircularProgressIndicator());
              // }

              if (invoices.isEmpty) {
                // Show empty state message if no invoices exist
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.receipt_long_outlined,
                            size: 60,
                            color:
                                theme.colorScheme.secondary.withOpacity(0.5)),
                        const SizedBox(height: 16),
                        Text(
                          'No invoices found for this client.',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.secondary),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        // Button to quickly add the first invoice
                        TextButton.icon(
                          icon: const Icon(Icons.add_card_outlined),
                          label: const Text('Add First Invoice'),
                          onPressed: () =>
                              controller.goToAddInvoice(client: client),
                        )
                      ],
                    ),
                  ),
                );
              }

              // Display the list using ListView.builder
              return ListView.builder(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, bottom: 16), // Consistent padding
                itemCount: invoices.length,
                itemBuilder: (context, index) {
                  final invoice = invoices[index];
                  // Use the reusable InvoiceCard widget
                  return InvoiceCard(
                    invoice: invoice,
                    currencyFormat: currencyFormat, // Pass formatter
                    onTap: () => controller.viewInvoiceDetails(
                        invoice), // Navigate to invoice detail
                    onDelete: () => controller.deleteInvoiceWithConfirmation(
                        invoice), // Add delete action
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
