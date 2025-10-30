// lib/features/home/views/citizen_home_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/widget/menu_drawer.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../controllers/citizen_home_controller.dart';
import '../../../routes/app_routes.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/feature_grid.dart';

import '../../news/controllers/news_controller.dart';
import '../../../data/models/news_article_model.dart';

class CitizenHomeScreen extends GetView<CitizenHomeController> {
  const CitizenHomeScreen({super.key});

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
                            'Welcome,',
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
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Quick Actions',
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
                            icon: Icons.psychology,
                            title: AppStrings.askAI,
                            color: AppColors.primaryBlue,
                            onTap: () => Get.toNamed(Routes.AI_CHAT),
                          ),
                          FeatureItem(
                            icon: Icons.library_books,
                            title: AppStrings.lawLibrary,
                            color: AppColors.success,
                            onTap: () => Get.toNamed(Routes.LAW_LIBRARY),
                          ),
                          FeatureItem(
                            icon: Icons.description,
                            title: AppStrings.documentTemplates,
                            color: AppColors.warning,
                            onTap: () => Get.toNamed(Routes.DOCUMENTS),
                          ),
                          FeatureItem(
                            icon: Icons.people,
                            title: AppStrings.findLawyer,
                            color: AppColors.error,
                            onTap: () => Get.toNamed(Routes.LAWYER_DIRECTORY),
                          ),
                          FeatureItem(
                            icon: Icons.article,
                            title: AppStrings.news,
                            color: AppColors.info,
                            onTap: () => Get.toNamed(Routes.NEWS),
                          ),
                          FeatureItem(
                            icon: Icons.gavel,
                            title: AppStrings.knowYourRights,
                            color: AppColors.citizenColor,
                            onTap: () {
                              Get.toNamed(Routes.KNOW_YOUR_RIGHTS);
                            },
                          ),
                          FeatureItem(
                            icon: Icons.post_add, // Or Icons.work_outline
                            title: 'Post A Job', // Your desired title
                            color: AppColors
                                .studentColor, // Example color, choose one you like
                            onTap: () => Get.toNamed(Routes
                                .POST_OPPORTUNITY), // Navigate to the posting screen
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Recent Updates',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildNewsSection(context, newsController),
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
        heroTag: 'fab_citizen',
        onPressed: () => Get.toNamed(Routes.AI_CHAT),
        backgroundColor: AppColors.primaryBlue,
        icon: const Icon(Icons.psychology),
        label: const Text('Ask AI'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // Custom App Bar with Drawer Button and Notification Icon
  Widget _buildAppBar(GlobalKey<ScaffoldState> key, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu),
            color: Theme.of(context).colorScheme.onBackground,
            onPressed: () => key.currentState?.openDrawer(),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.balance,
              color: AppColors.textWhite,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.appName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              Text(
                AppStrings.tagline,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () => Get.toNamed(Routes.NOTIFICATIONS),
            icon: const Icon(Icons.notifications_outlined),
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ],
      ),
    );
  }

  // Responsive News Section
  Widget _buildNewsSection(
      BuildContext context, NewsController newsController) {
    return Obx(() {
      if (newsController.isLoading.value &&
          newsController.newsArticles.isEmpty) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.25,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (newsController.newsArticles.isEmpty) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.25,
          child: const Center(
            child: Text('No recent news.'),
          ),
        );
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = MediaQuery.of(context).size.width;
          final cardWidth = screenWidth * 0.8;

          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.25,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: newsController.newsArticles.length > 3
                  ? 3
                  : newsController.newsArticles.length,
              itemBuilder: (context, index) {
                final NewsArticle article = newsController.newsArticles[index];
                return InkWell(
                  onTap: () =>
                      Get.toNamed(Routes.NEWS_DETAIL, arguments: article),
                  child: Container(
                    width: cardWidth.clamp(280.0, 320.0),
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              article.source,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Flexible(
                            child: Text(
                              article.title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color:
                                    Theme.of(context).colorScheme.onBackground,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Flexible(
                            flex: 2,
                            child: Text(
                              article.summary,
                              style: TextStyle(
                                fontSize: 14,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            article.date,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      );
    });
  }

  // Bottom Navigation Bar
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
