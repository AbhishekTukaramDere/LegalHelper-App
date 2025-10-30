// lib/features/news/views/news_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/features/news/controllers/news_controller.dart';
import 'package:legal_helper/features/news/widgets/news_card.dart';
import 'package:legal_helper/routes/app_routes.dart';

class NewsScreen extends GetView<NewsController> {
  const NewsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Legal News'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.textWhite,
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.newsArticles.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.newsArticles.isEmpty) {
          return const Center(child: Text('No news articles found.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: controller.newsArticles.length,
          itemBuilder: (context, index) {
            final article = controller.newsArticles[index];
            return NewsCard(
              article: article,
              onTap: () {
                Get.toNamed(Routes.NEWS_DETAIL, arguments: article);
              },
            );
          },
        );
      }),
    );
  }
}
