// File: lib/features/billing/views/billing_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // For number formatting
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/client_model.dart';
import '../controllers/billing_controller.dart';

class BillingScreen extends GetView<BillingController> {
  const BillingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized (using Get.put or lazyPut in bindings)
    final BillingController ctrl = Get.find<
        BillingController>(); // Use find since it should be put by AppPages
    final theme = Theme.of(context);
    // Consistent currency formatting
    final currencyFormat = NumberFormat.currency(
      locale: 'en_IN', // India locale
      symbol: '₹', // Rupee symbol
      decimalDigits: 2,
    );

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.warning, // Match the feature color theme
        foregroundColor: AppColors.textWhite,
        title: const Text('Billing & Invoicing'),
        actions: [
          IconButton(
            tooltip: 'Add Invoice',
            onPressed: () =>
                ctrl.goToAddInvoice(), // Navigate to add invoice screen
            icon: const Icon(Icons.add_card_outlined), // Use outlined icon
          ),
          IconButton(
            tooltip: 'Add Client',
            onPressed: ctrl.goToAddClient, // Navigate to add client screen
            icon: const Icon(
                Icons.person_add_alt_1_outlined), // Use outlined icon
          ),
        ],
      ),
      body: Column(
        children: [
          // --- Summary Section ---
          Container(
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.surface, // Use surface color for contrast
            child: Obx(
              // Update stats reactively
              () => Row(
                children: [
                  Expanded(
                    child: _StatBox(
                      title: 'Total Billed',
                      value: currencyFormat.format(
                          ctrl.totalBilled.value), // Use currency format
                      color: AppColors.info,
                      icon: Icons.receipt_long_outlined, // More relevant icon
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatBox(
                      title: 'Total Received',
                      value: currencyFormat.format(
                          ctrl.totalReceived.value), // Use currency format
                      color: AppColors.success,
                      icon: Icons.check_circle_outline,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatBox(
                      title: 'Total Pending',
                      value: currencyFormat.format(
                          ctrl.totalPending.value), // Use currency format
                      // Color changes based on whether there's pending amount
                      color: ctrl.totalPending.value > 0
                          ? AppColors.error
                          : AppColors.textTertiary,
                      icon: ctrl.totalPending.value > 0
                          ? Icons.hourglass_bottom_outlined
                          : Icons
                              .price_check_outlined, // Change icon based on state
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Clients',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                // Optionally add sorting or filtering options here later
              ],
            ),
          ),

          // --- Client List Section ---
          Expanded(
            child: Obx(() {
              // Rebuild list when clients or their balances change
              if (ctrl.isLoadingClients.value && ctrl.clients.isEmpty) {
                // Show loader only if list is empty and loading
                return const Center(child: CircularProgressIndicator());
              }
              if (ctrl.clients.isEmpty) {
                // Show empty state message
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.people_outline,
                            size: 60,
                            color:
                                theme.colorScheme.secondary.withOpacity(0.5)),
                        const SizedBox(height: 16),
                        Text(
                          'No Clients Found',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.secondary),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Get started by adding your first client using the button below or the "+" icon above.',
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: theme.colorScheme.secondary),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Display Client List using ListView.builder for performance
              return ListView.builder(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, bottom: 80), // Add padding for FAB
                itemCount: ctrl.clients.length,
                itemBuilder: (context, index) {
                  final client = ctrl.clients[index];
                  // Use Obx specifically for the balance part to optimize rebuilds
                  return Obx(() {
                    // Get balance from the reactive map, default to 0.0
                    final balance = ctrl.clientBalances[client.id] ?? 0.0;
                    return _ClientCard(
                      client: client,
                      balance: balance,
                      currencyFormat: currencyFormat, // Pass formatter
                      onTap: () =>
                          ctrl.viewClientDetails(client), // Navigate on tap
                    );
                  });
                },
              );
            }),
          ),
        ],
      ),
      // Floating Action Button to add client quickly
      floatingActionButton: FloatingActionButton.extended(
        onPressed: ctrl.goToAddClient,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Add Client'),
        backgroundColor: AppColors.warning, // Match AppBar color
        foregroundColor: AppColors.textWhite,
      ),
    );
  }
}

// --- Reusable Widgets ---

// StatBox for summary cards at the top
class _StatBox extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _StatBox({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
          color: theme
              .colorScheme.background, // Use background for better contrast
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: color.withOpacity(0.4), width: 1.0) // Subtle border
          ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Flexible title to prevent overflow
              Flexible(
                child: Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.secondary,
                  ),
                  overflow: TextOverflow.ellipsis, // Handle long titles
                ),
              ),
              Icon(icon, color: color, size: 18), // Slightly larger icon
            ],
          ),
          const SizedBox(height: 8),
          // Flexible value to prevent overflow
          FittedBox(
            // Ensure value fits if it's very large
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// ClientCard for displaying individual client summary in the list
class _ClientCard extends StatelessWidget {
  final ClientModel client;
  final double balance;
  final NumberFormat currencyFormat;
  final VoidCallback onTap;

  const _ClientCard({
    required this.client,
    required this.balance,
    required this.currencyFormat,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool hasPending = balance > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1.5, // Slightly more elevation
      shadowColor: theme.shadowColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        // Leading avatar with initials
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
          foregroundColor: AppColors.primaryBlue,
          child: Text(
            client.name.isNotEmpty ? client.name[0].toUpperCase() : '?',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        // Client name
        title: Text(
          client.name,
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // Contact info (phone or email)
        subtitle: Text(
          client.phone ?? client.email ?? 'No contact info',
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.secondary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // Trailing section for balance and status
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Formatted balance amount
            Text(
              currencyFormat.format(balance),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                // Red if pending, Green if settled
                color: hasPending ? AppColors.error : AppColors.success,
              ),
            ),
            const SizedBox(height: 2),
            // Status text ("Pending" or "Settled")
            Text(
              hasPending ? 'Pending' : 'Settled',
              style: TextStyle(
                fontSize: 10,
                // Red if pending, Green if settled
                color: hasPending ? AppColors.error : AppColors.success,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        onTap: onTap, // Action to view client details
      ),
    );
  }
}
