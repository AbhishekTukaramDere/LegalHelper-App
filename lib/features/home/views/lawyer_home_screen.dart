// File: /lib/features/home/views/lawyer_home_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/widget/menu_drawer.dart'; // [cite: 768]
import '../../../core/constants/app_colors.dart'; // [cite: 768]
import '../../../core/constants/app_strings.dart'; // [cite: 768]
import '../controllers/lawyer_home_controller.dart'; // [cite: 768]
import '../../../routes/app_routes.dart'; // [cite: 768]
import '../widgets/search_bar_widget.dart'; // [cite: 768]
import '../widgets/feature_grid.dart'; // [cite: 768]

// Make sure LawyerHomeController is properly bound in your AppPages or explicitly put here
// e.g., using Get.put(LawyerHomeController()) if not using bindings

class LawyerHomeScreen extends GetView<LawyerHomeController> {
  // [cite: 768]
  const LawyerHomeScreen({Key? key}) : super(key: key); // [cite: 768]

  @override
  Widget build(BuildContext context) {
    // [cite: 769]
    final scaffoldKey = GlobalKey<ScaffoldState>(); // [cite: 769]
    // Ensure controller is initialized if not using bindings
    // Get.put(LawyerHomeController()); // Uncomment if not using GetX bindings

    return Scaffold(
      // [cite: 770]
      key: scaffoldKey, // [cite: 770]
      backgroundColor: Theme.of(context).colorScheme.background, // [cite: 770]
      drawer: const MenuDrawer(), // [cite: 770]
      body: SafeArea(
        // [cite: 770]
        child: Column(
          // [cite: 770]
          children: [
            _buildAppBar(context, scaffoldKey), // [cite: 770]
            Padding(
              // [cite: 770]
              padding: const EdgeInsets.all(16.0), // [cite: 770]
              child: SearchBarWidget(
                // [cite: 771]
                onSearch: controller.onSearch, // [cite: 771]
                onVoiceSearch: controller.onVoiceSearch, // [cite: 771]
              ),
            ),
            Expanded(
              // [cite: 771]
              child: SingleChildScrollView(
                // [cite: 771]
                child: Column(
                  // [cite: 772]
                  crossAxisAlignment: CrossAxisAlignment.start, // [cite: 772]
                  children: [
                    Padding(
                      // [cite: 772]
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0), // [cite: 772]
                      child: Column(
                        // [cite: 773]
                        crossAxisAlignment:
                            CrossAxisAlignment.start, // [cite: 773]
                        children: [
                          Text(
                            // [cite: 773]
                            'Good Morning,', // [cite: 774]
                            style: TextStyle(
                              // [cite: 774]
                              fontSize: 16, // [cite: 774]
                              color: Theme.of(context)
                                  .colorScheme
                                  .secondary, // [cite: 775]
                            ),
                          ),
                          const SizedBox(height: 4), // [cite: 775]
                          Obx(
                            // [cite: 776]
                            () => Text(
                              // [cite: 776]
                              'Adv.        ${controller.userName.value}', // [cite: 777]
                              style: TextStyle(
                                // [cite: 777]
                                fontSize: 24, // [cite: 777]
                                fontWeight: FontWeight.bold, // [cite: 777]
                                color: // [cite: 778]
                                    Theme.of(context)
                                        .colorScheme
                                        .onBackground, // [cite: 778]
                              ),
                            ), // [cite: 779]
                          ),
                        ],
                      ),
                    ), // [cite: 780]
                    const SizedBox(height: 24), // [cite: 780]

                    // --- MODIFIED Dashboard Stats Section ---
                    Padding(
                      // [cite: 781]
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0), // [cite: 781]
                      child: Obx(() {
                        // Wrap Row in Obx to listen for stat changes
                        if (controller.isLoadingStats.value) {
                          // Show placeholders or shimmer while loading
                          return Row(
                            children: [
                              Expanded(child: _buildLoadingStatCard(context)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildLoadingStatCard(context)),
                            ],
                          );
                        } else {
                          // Show actual stats once loaded
                          return Row(
                            // [cite: 781]
                            children: [
                              Expanded(
                                // [cite: 781]
                                child: _StatCard(
                                  // [cite: 782]
                                  title: 'Active Cases', // [cite: 782]
                                  // Use controller value
                                  value: controller.activeCaseCount.value
                                      .toString(),
                                  icon: Icons.folder_open, // [cite: 783]
                                  color: AppColors.primaryBlue, // [cite: 783]
                                  // Optional: Add onTap to navigate to a case list screen
                                  // onTap: () => Get.toNamed(Routes.ACTIVE_CASES_LIST),
                                ),
                              ), // [cite: 783]
                              const SizedBox(width: 12), // [cite: 784]
                              Expanded(
                                // [cite: 784]
                                child: _StatCard(
                                  // [cite: 784]
                                  title:
                                      'Upcoming Appointments', // More specific title // [cite: 785]
                                  // Use controller value
                                  value: controller
                                      .upcomingAppointmentCount.value
                                      .toString(),
                                  icon: Icons.calendar_today, // [cite: 785]
                                  color: AppColors.success, // [cite: 785]
                                  // Optional: Add onTap to navigate to the calendar/appointments
                                  onTap: () => Get.toNamed(Routes.CALENDAR),
                                ), // [cite: 786]
                              ),
                            ],
                          );
                        }
                      }),
                    ), // [cite: 787]
                    // --- END OF MODIFIED Section ---

                    const SizedBox(height: 24), // [cite: 787]

                    Padding(
                      // [cite: 787]
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0), // [cite: 787]
                      child: Text(
                        // [cite: 788]
                        'Professional Tools', // [cite: 788]
                        style: TextStyle(
                          // [cite: 788]
                          fontSize: 18, // [cite: 788]
                          fontWeight: FontWeight.bold, // [cite: 789]
                          color: Theme.of(context)
                              .colorScheme
                              .onBackground, // [cite: 789]
                        ),
                      ),
                    ), // [cite: 790]

                    const SizedBox(height: 16), // [cite: 790]

                    Padding(
                      // [cite: 790]
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0), // [cite: 790]
                      child: FeatureGrid(
                        // [cite: 790]
                        features: [
                          // [cite: 791]
                          FeatureItem(
                            // [cite: 791]
                            icon: Icons.calendar_month, // [cite: 791]
                            title: AppStrings.calendarScheduling, // [cite: 791]
                            color: AppColors.success, // [cite: 792]
                            onTap: () =>
                                Get.toNamed(Routes.CALENDAR), // [cite: 792]
                          ),
                          FeatureItem(
                            // [cite: 793]
                            icon: Icons.receipt_long, // [cite: 793]
                            title: AppStrings.billingInvoicing, // [cite: 793]
                            color: AppColors.warning, // [cite: 793]
                            onTap: () =>
                                Get.toNamed(Routes.BILLING), // [cite: 794]
                          ),
                          FeatureItem(
                            // [cite: 794]
                            icon: Icons.search, // [cite: 795]
                            title: AppStrings.legalSearch, // [cite: 795]
                            color: AppColors.info, // [cite: 795]
                            onTap: () =>
                                Get.toNamed(Routes.LAW_LIBRARY), // [cite: 795]
                          ), // [cite: 796]
                          FeatureItem(
                            // [cite: 796]
                            icon: Icons.group_add_outlined, // [cite: 796]
                            title: 'Hire Someone', // [cite: 797]
                            color: AppColors.studentColor, // [cite: 797]
                            onTap: () => Get.toNamed(
                                Routes.POST_OPPORTUNITY), // [cite: 797]
                          ),
                          FeatureItem(
                            // [cite: 798]
                            icon: Icons.psychology, // [cite: 798]
                            title: AppStrings.aiLegalAssistant, // [cite: 798]
                            color: AppColors.primaryBlue, // [cite: 799]
                            onTap: () =>
                                Get.toNamed(Routes.AI_CHAT), // [cite: 799]
                          ),
                          FeatureItem(
                            // [cite: 799]
                            icon: Icons.description, // [cite: 800]
                            title: AppStrings.documentTemplates, // [cite: 800]
                            color: AppColors.citizenColor, // [cite: 800]
                            onTap: () =>
                                Get.toNamed(Routes.DOCUMENTS), // [cite: 801]
                          ),
                          FeatureItem(
                            // [cite: 801]
                            icon: Icons.video_call, // [cite: 801]
                            title: AppStrings.virtualVideoChat, // [cite: 802]
                            color: AppColors.lawyerColor, // [cite: 802]
                            onTap: () {
                              // [cite: 802]
                              Get.snackbar(
                                  'Coming Soon', // [cite: 803]
                                  'Virtual Video Chat feature is under development.'); // [cite: 803]
                            }, // [cite: 804]
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24), // [cite: 805]
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context), // [cite: 806]
      floatingActionButton: FloatingActionButton.extended(
        // [cite: 806]
        heroTag: 'fab_lawyer', // [cite: 806]
        onPressed: () => Get.toNamed(Routes.AI_CHAT), // [cite: 806]
        backgroundColor: AppColors.lawyerColor, // [cite: 806]
        icon: const Icon(Icons.psychology), // [cite: 806]
        label: const Text('AI Assistant'), // [cite: 806]
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat, // [cite: 806]
    ); // [cite: 807]
  }

  // --- Keep Existing Widgets ---
  Widget _buildAppBar(
      // [cite: 807]
      BuildContext context,
      GlobalKey<ScaffoldState> scaffoldKey) {
    // [cite: 807]
    return Container(
      // [cite: 807]
      padding: const EdgeInsets.all(16), // [cite: 807]
      child: Row(
        // [cite: 807]
        children: [
          // Hamburger menu button
          IconButton(
            // [cite: 807]
            icon: const Icon(Icons.menu), // [cite: 807]
            color: Theme.of(context).colorScheme.onBackground, // [cite: 807]
            onPressed: () =>
                scaffoldKey.currentState?.openDrawer(), // [cite: 808]
            tooltip: 'Open menu', // [cite: 808]
          ),
          Container(
            // [cite: 808]
            padding: const EdgeInsets.all(12), // [cite: 808]
            decoration: BoxDecoration(
              // [cite: 808]
              color: AppColors.lawyerColor.withOpacity(0.1), // [cite: 808]
              borderRadius: BorderRadius.circular(12), // [cite: 808]
            ), // [cite: 809]
            child: const Icon(
              // [cite: 809]
              Icons.gavel, // [cite: 809]
              color: AppColors.lawyerColor, // [cite: 809]
              size: 24, // [cite: 809]
            ),
          ),
          const SizedBox(width: 12), // [cite: 810]
          Column(
            // [cite: 810]
            crossAxisAlignment: CrossAxisAlignment.start, // [cite: 810]
            children: [
              Text(
                // [cite: 810]
                'Lawyer Dashboard', // [cite: 810]
                style: TextStyle(
                  // [cite: 810]
                  fontSize: 20, // [cite: 811]
                  fontWeight: FontWeight.bold, // [cite: 811]
                  color:
                      Theme.of(context).colorScheme.onBackground, // [cite: 811]
                ),
              ),
              Text(
                // [cite: 811]
                'Manage your practice', // [cite: 812]
                style: TextStyle(
                    // [cite: 812]
                    fontSize: 12, // [cite: 812]
                    color:
                        Theme.of(context).colorScheme.secondary), // [cite: 812]
              ),
            ],
          ), // [cite: 813]
          const Spacer(), // [cite: 813]
          IconButton(
            // [cite: 813]
            onPressed: () {
              // [cite: 813]
              Get.toNamed(Routes.NOTIFICATIONS); // [cite: 813]
            }, // [cite: 814]
            icon: const Icon(Icons.notifications_outlined), // [cite: 814]
            color: Theme.of(context).colorScheme.onBackground, // [cite: 814]
          ),
        ],
      ),
    ); // [cite: 815]
  }

  Widget _buildBottomNav(BuildContext context) {
    // [cite: 815]
    return Obx(
      // [cite: 815]
      () => NavigationBar(
        // [cite: 815]
        selectedIndex: controller.selectedTab.value, // [cite: 815]
        onDestinationSelected: controller.changeTab, // [cite: 815]
        backgroundColor: Theme.of(context).colorScheme.surface, // [cite: 815]
        destinations: const [
          // [cite: 815]
          NavigationDestination(
            // [cite: 815]
            icon: Icon(Icons.home_outlined), // [cite: 815]
            selectedIcon: Icon(Icons.home), // [cite: 815]
            label: AppStrings.home, // [cite: 816]
          ),
          NavigationDestination(
            // [cite: 816]
            icon: Icon(Icons.person_outline), // [cite: 816]
            selectedIcon: Icon(Icons.person), // [cite: 816]
            label: AppStrings.profile, // [cite: 816]
          ),
          NavigationDestination(
            // [cite: 816]
            icon: Icon(Icons.settings_outlined), // [cite: 816]
            selectedIcon: Icon(Icons.settings), // [cite: 817]
            label: AppStrings.settings, // [cite: 817]
          ),
        ],
      ),
    ); // [cite: 818]
  }

  // Helper widget to show loading placeholders for stats
  Widget _buildLoadingStatCard(BuildContext context) {
    // Determine placeholder color based on theme
    Color placeholderColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.grey[700]! // Darker placeholder for dark theme
        : Colors.grey[300]!; // Lighter placeholder for light theme

    return Container(
      height: 130, // Approximate height of the _StatCard
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // Use a subtle surface color for the loading card background
        color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Placeholder for the icon
          Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                  color: placeholderColor,
                  borderRadius: BorderRadius.circular(8))),
          const SizedBox(height: 12),
          // Placeholder for the large value text
          Container(
              width: 60,
              height: 28,
              decoration: BoxDecoration(
                  color: placeholderColor,
                  borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 8), // Adjusted spacing
          // Placeholder for the title text
          Container(
              width: 100,
              height: 14,
              decoration: BoxDecoration(
                  color: placeholderColor,
                  borderRadius: BorderRadius.circular(4))),
        ],
      ),
    );
  }
} // End of LawyerHomeScreen class

// --- MODIFIED _StatCard Widget (Add onTap) ---
class _StatCard extends StatelessWidget {
  // [cite: 818]
  final String title; // [cite: 818]
  final String value; // [cite: 818]
  final IconData icon; // [cite: 818]
  final Color color; // [cite: 818]
  final VoidCallback? onTap; // Optional callback added

  const _StatCard({
    // [cite: 819]
    required this.title, // [cite: 819]
    required this.value, // [cite: 819]
    required this.icon, // [cite: 819]
    required this.color, // [cite: 819]
    this.onTap, // Add onTap to constructor
  }); // [cite: 819]

  @override
  Widget build(BuildContext context) {
    // [cite: 820]
    // Wrap with InkWell only if onTap is provided, otherwise just return the Container
    Widget cardContent = Container(
      // [cite: 820]
      padding: const EdgeInsets.all(16), // [cite: 820]
      decoration: BoxDecoration(
        // [cite: 820]
        color: color.withOpacity(0.1), // [cite: 820]
        borderRadius: BorderRadius.circular(16), // [cite: 820]
        border: Border.all(color: color.withOpacity(0.3)), // [cite: 820]
      ),
      child: Column(
        // [cite: 820]
        crossAxisAlignment: CrossAxisAlignment.start, // [cite: 820]
        children: [
          Icon(icon, color: color, size: 32), // [cite: 820]
          const SizedBox(height: 12), // [cite: 821]
          Text(
            // [cite: 821]
            value, // [cite: 821]
            style: TextStyle(
              // [cite: 821]
              fontSize: 28, // [cite: 821]
              fontWeight: FontWeight.bold, // [cite: 821]
              color: color, // [cite: 821]
            ), // [cite: 822]
          ),
          const SizedBox(height: 4), // [cite: 822]
          Text(
            // [cite: 822]
            title, // [cite: 822]
            style: TextStyle(
              // [cite: 822]
              fontSize: 14, // [cite: 822]
              color: Theme.of(context).colorScheme.secondary, // [cite: 822]
            ), // [cite: 823]
          ),
        ],
      ),
    ); // [cite: 823]

    // If onTap is provided, wrap the content in an InkWell for tap feedback
    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(16), // Match container border radius
        child: cardContent,
      );
    } else {
      // Otherwise, just return the container without tap functionality
      return cardContent;
    }
  }
} // End of _StatCard class [cite: 824]
