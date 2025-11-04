// lib/features/profile/views/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/data/models/role_enum.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/profile_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../data/models/user_model.dart'; // Import the UserModel

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  // Helper method to get the correct icon for the user's role
  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.lawyer:
        return Icons.gavel_outlined;
      case UserRole.student:
        return Icons.school_outlined;
      case UserRole.citizen:
        return Icons.person_outline;
      default:
        return Icons.person_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.user.value == null) {
          return Center(
            child: Text(
              'Could not load profile. Please try again.',
              style: TextStyle(color: theme.colorScheme.secondary),
            ),
          );
        }

        final user = controller.user.value!;

        // *** PREPARE AVATAR WIDGET ***
        final profileImageUrl = user.profilePhotoUrl;
        ImageProvider? backgroundImage;
        Widget? child;

        if (profileImageUrl != null) {
          backgroundImage = NetworkImage(profileImageUrl);
        } else {
          child = Icon(
            Icons.person,
            size: 40,
            color: AppColors.primaryBlue,
          );
        }
        // *** END AVATAR PREPARATION ***

        // Use DefaultTabController to manage the new tab layout
        return DefaultTabController(
          length: 3, // We will have 3 tabs
          child: CustomScrollView(
            slivers: [
              // --- This is the flexible App Bar ---
              SliverAppBar(
                expandedHeight: 280.0,
                floating: false,
                pinned: true,
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.textWhite,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => Get.toNamed(Routes.EDIT_PROFILE),
                    tooltip: 'Edit Profile',
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  titlePadding: const EdgeInsets.only(bottom: 60),
                  title: Text(
                    user.identity?.fullName ?? user.displayName ?? 'User',
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryGradient,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20), // Space for status bar

                          // *** MODIFIED CIRCLE AVATAR ***
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: AppColors.textWhite,
                            backgroundImage: backgroundImage,
                            child: child,
                          ),
                          // *** END OF MODIFICATION ***

                          const SizedBox(height: 12),
                          // Role Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.textWhite.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(_getRoleIcon(user.role),
                                    color: AppColors.textWhite, size: 14),
                                const SizedBox(width: 8),
                                Text(
                                  user.role.name.capitalizeFirst ??
                                      user.role.name,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // --- This is the new TabBar ---
                bottom: TabBar(
                  indicatorColor: AppColors.textWhite,
                  labelColor: AppColors.textWhite,
                  unselectedLabelColor: AppColors.textWhite.withOpacity(0.7),
                  tabs: [
                    const Tab(
                      icon: Icon(Icons.person_pin_outlined),
                      text: 'Personal',
                    ),
                    Tab(
                      icon: Icon(_getRoleIcon(user.role)),
                      text: user.role.name.capitalizeFirst ?? user.role.name,
                    ),
                    const Tab(
                      icon: Icon(Icons.apps_outlined),
                      text: 'Actions',
                    ),
                  ],
                ),
              ),

              // --- This is the TabBarView ---
              // Use SliverFillRemaining to make the TabBarView fill the rest of the screen
              SliverFillRemaining(
                child: TabBarView(
                  children: [
                    // --- Tab 1: Personal Info ---
                    _buildPersonalTab(theme, user),

                    // --- Tab 2: Role-Specific Info ---
                    _buildRoleTab(theme, user),

                    // --- Tab 3: Actions & Logout ---
                    _buildActionsTab(theme),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // --- Tab 1 Helper ---
  Widget _buildPersonalTab(ThemeData theme, UserModel user) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          _buildSectionCard(
            theme: theme,
            title: 'Personal Identity',
            icon: Icons.person_search_outlined,
            children: [
              _buildInfoRow(theme, 'Full Name',
                  user.identity?.fullName ?? 'Not Provided'),
              _buildInfoRow(theme, "Father's Name", user.identity?.fatherName),
              _buildInfoRow(theme, "Mother's Name", user.identity?.motherName),
              _buildInfoRow(theme, 'Date of Birth',
                  user.identity?.dateOfBirth?.toIso8601String().split('T')[0]),
              _buildInfoRow(theme, 'PAN Number', user.identity?.panNumber),
              _buildInfoRow(theme, 'Aadhaar', user.identity?.aadhaarNumber),
            ],
          ),
          _buildSectionCard(
            theme: theme,
            title: 'Contact Details',
            icon: Icons.contact_mail_outlined,
            children: [
              _buildInfoRow(theme, 'Mobile', user.contact?.mobileNumber),
              _buildInfoRow(theme, 'Email', user.email),
              _buildInfoRow(theme, 'WhatsApp', user.contact?.whatsAppNumber),
              _buildInfoRow(theme, 'Permanent Address',
                  user.contact?.permanentAddress?.addressLine),
              _buildInfoRow(theme, 'Current Address',
                  user.contact?.currentAddress?.addressLine),
            ],
          ),
        ],
      ),
    );
  }

  // --- Tab 2 Helper ---
  Widget _buildRoleTab(ThemeData theme, UserModel user) {
    // This helper builds the correct card based on the user's role
    Widget roleSection;
    switch (user.role) {
      case UserRole.citizen:
        roleSection = Column(
          children: [
            _buildSectionCard(
              theme: theme,
              title: 'Employment Details',
              icon: Icons.work_outline,
              children: [
                _buildInfoRow(
                    theme, 'Employer', user.citizenEmployment?.employerName),
                _buildInfoRow(
                    theme, 'Designation', user.citizenEmployment?.designation),
                _buildInfoRow(theme, 'Income', user.citizenEmployment?.income),
              ],
            ),
            _buildSectionCard(
              theme: theme,
              title: 'Financial Details',
              icon: Icons.account_balance_outlined,
              children: [
                _buildInfoRow(
                    theme, 'Bank Name', user.citizenFinancials?.bankName),
                _buildInfoRow(theme, 'Income Range',
                    user.citizenFinancials?.annualIncomeRange),
                _buildInfoRow(theme, 'Tax Payer',
                    user.citizenFinancials?.isTaxPayer == true ? 'Yes' : 'No'),
              ],
            ),
          ],
        );
        break;
      case UserRole.student:
        roleSection = Column(
          children: [
            _buildSectionCard(
              theme: theme,
              title: 'Educational Details',
              icon: Icons.school_outlined,
              children: [
                _buildInfoRow(
                    theme, 'College', user.studentEducation?.collegeName),
                _buildInfoRow(
                    theme, 'Course', user.studentEducation?.courseType),
                _buildInfoRow(
                    theme, 'Current Year', user.studentEducation?.currentYear),
                _buildInfoRow(theme, 'CGPA', user.studentEducation?.cgpa),
              ],
            ),
            _buildSectionCard(
              theme: theme,
              title: 'Career Preferences',
              icon: Icons.track_changes_outlined,
              children: [
                _buildInfoRow(theme, 'Preferred Field',
                    user.studentProfessional?.practiceAreas?.join(', ')),
                _buildInfoRow(theme, 'Skills',
                    user.studentProfessional?.skills?.join(', ')),
              ],
            ),
          ],
        );
        break;
      case UserRole.lawyer:
        roleSection = Column(
          children: [
            _buildSectionCard(
              theme: theme,
              title: 'Practice Details',
              icon: Icons.gavel_outlined,
              children: [
                _buildInfoRow(theme, 'Bar Council No.',
                    user.lawyerPractice?.barCouncilNumber),
                _buildInfoRow(
                    theme, 'Bar Council', user.lawyerPractice?.barCouncilState),
                _buildInfoRow(theme, 'Practice Area',
                    user.lawyerPractice?.primaryPracticeArea),
                _buildInfoRow(theme, 'Years in Practice',
                    user.lawyerPractice?.yearsInPractice),
              ],
            ),
            _buildSectionCard(
              theme: theme,
              title: 'Firm Details',
              icon: Icons.business_outlined,
              children: [
                _buildInfoRow(theme, 'Firm Name', user.lawyerFirm?.firmName),
                _buildInfoRow(theme, 'Firm Email', user.lawyerFirm?.firmEmail),
                _buildInfoRow(theme, 'Website', user.lawyerFirm?.firmWebsite),
              ],
            ),
          ],
        );
        break;
      default:
        roleSection = const Center(child: Text("No role-specific data."));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: roleSection,
    );
  }

  // --- Tab 3 Helper ---
  Widget _buildActionsTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          _buildSectionCard(
            theme: theme,
            title: 'Quick Actions',
            icon: Icons.apps,
            children: [
              _buildActionTile(
                  theme,
                  Icons.settings_outlined,
                  'App Settings',
                  'Theme, Language, Notifications',
                  () => Get.toNamed(Routes.SETTINGS)),
              _buildActionTile(theme, Icons.help_outline, 'Help & Support',
                  'View FAQs and guides', () => Get.toNamed(Routes.FAQS)),
              _buildActionTile(
                  theme,
                  Icons.privacy_tip_outlined,
                  'Privacy Policy',
                  'How we handle your data',
                  () => Get.toNamed(Routes.PRIVACY_POLICY)),
              _buildActionTile(theme, Icons.info_outline, 'About Us',
                  'Our mission and version', () => Get.toNamed(Routes.ABOUT)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: OutlinedButton.icon(
              onPressed: controller.logout,
              icon: const Icon(Icons.logout, color: AppColors.error),
              label: const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.error,
                ),
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppColors.error),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for a standardized section card
  Widget _buildSectionCard({
    required ThemeData theme,
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.dividerColor.withOpacity(0.5)),
        ),
        color: theme.colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: theme.colorScheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for a standardized data row
  Widget _buildInfoRow(ThemeData theme, String label, String? value) {
    final displayValue =
        (value == null || value.isEmpty) ? 'Not Provided' : value;
    final color = (value == null || value.isEmpty)
        ? theme.colorScheme.secondary.withOpacity(0.7)
        : theme.colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              displayValue,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for an action tile
  Widget _buildActionTile(ThemeData theme, IconData icon, String title,
      String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title,
          style:
              theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.secondary)),
      trailing: Icon(Icons.chevron_right, color: theme.colorScheme.secondary),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
    );
  }
}
