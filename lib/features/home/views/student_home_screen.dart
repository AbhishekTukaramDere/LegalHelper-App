import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/features/news/controllers/news_controller.dart';
import 'package:legal_helper/widget/menu_drawer.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../controllers/student_home_controller.dart';
import '../../../routes/app_routes.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/feature_grid.dart';

class StudentHomeScreen extends GetView<StudentHomeController> {
  const StudentHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    final newsController = Get.find<NewsController>();
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Theme.of(context).colorScheme.background,
      drawer: const MenuDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(scaffoldKey, context),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SearchBarWidget(
                onSearch: controller.onSearch,
                onVoiceSearch: controller.onVoiceSearch,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello Student,',
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Obx(
                            () => Text(
                              controller.userName.value,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color:
                                    Theme.of(context).colorScheme.onBackground,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Progress Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.studentColor,
                              AppColors.studentColor.withOpacity(0.7),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Your Learning Progress',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textWhite,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '65% Complete',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color:
                                          AppColors.textWhite.withOpacity(0.9),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  LinearProgressIndicator(
                                    value: 0.65,
                                    backgroundColor:
                                        AppColors.textWhite.withOpacity(0.3),
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                      AppColors.textWhite,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.textWhite.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.trending_up,
                                color: AppColors.textWhite,
                                size: 32,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Learning Resources',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: FeatureGrid(
                        features: [
                          FeatureItem(
                            icon: Icons.menu_book,
                            title: AppStrings.studyMaterial,
                            color: AppColors.studentColor,
                            onTap: () => Get.toNamed(Routes.LAW_LIBRARY),
                          ),
                          FeatureItem(
                            icon: Icons.library_books,
                            title: AppStrings.lawLibrary,
                            color: AppColors.info,
                            onTap: () => Get.toNamed(Routes.LAW_LIBRARY),
                          ),
                          FeatureItem(
                            icon: Icons.article,
                            title: AppStrings.news,
                            color: AppColors.warning,
                            // onTap: () {}, // This was commented out
                            onTap: () => Get.toNamed(
                                Routes.NEWS), // Now links to the News screen
                          ),
                          FeatureItem(
                            icon: Icons.quiz,
                            title: AppStrings.quiz,
                            color: AppColors.primaryBlue,
                            onTap: () => Get.toNamed(Routes.QUIZ_HOME),
                          ),
                          FeatureItem(
                            icon: Icons.work,
                            title: AppStrings.internships,
                            color: AppColors.error,
                            onTap: () => Get.toNamed(Routes.INTERNSHIPS),
                          ),
                          FeatureItem(
                            icon: Icons.psychology,
                            title: 'AI Tutor',
                            color: AppColors.citizenColor,
                            onTap: () => Get.toNamed(Routes.AI_CHAT),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'fab_student',
        onPressed: () => Get.toNamed(Routes.AI_CHAT),
        backgroundColor: AppColors.studentColor,
        icon: const Icon(Icons.psychology),
        label: const Text('AI Tutor'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildAppBar(
      GlobalKey<ScaffoldState> scaffoldKey, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Hamburger menu button
          IconButton(
            icon: const Icon(Icons.menu),
            color: Theme.of(context).colorScheme.onBackground,
            onPressed: () => scaffoldKey.currentState?.openDrawer(),
            tooltip: 'Open menu',
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.studentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.school,
              color: AppColors.studentColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Student Portal',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              Text(
                'Learn and Grow',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ],
          ),
          const Spacer(),

          IconButton(
            onPressed: () {
              Get.toNamed(Routes.NOTIFICATIONS);
            },
            icon: const Icon(Icons.notifications_outlined),
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Obx(
      () => NavigationBar(
        selectedIndex: controller.selectedTab.value,
        onDestinationSelected: controller.changeTab,
        backgroundColor: Theme.of(context).colorScheme.surface,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: AppStrings.home,
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: AppStrings.profile,
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: AppStrings.settings,
          ),
        ],
      ),
    );
  }
}
