// lib/features/news/controllers/news_controller.dart
import 'package:get/get.dart';
import '../../../data/models/news_article_model.dart';

class NewsController extends GetxController {
  final isLoading = false.obs;
  final RxList<NewsArticle> newsArticles = <NewsArticle>[].obs;

  // Hardcoded news data
  final List<NewsArticle> _sampleNews = [
    NewsArticle(
      id: '1',
      title: 'Family Law: New Guidelines for Child Custody Battles',
      summary:
          'The High Court of Delhi has issued new, child-centric guidelines for judges presiding over custody battles...',
      body:
          'The High Court of Delhi has issued a comprehensive set of child-centric guidelines for family courts. These guidelines emphasize the "best interests of the child" above all, encouraging mandatory mediation and the appointment of child psychologists in contested cases. This move is aimed at reducing the trauma children face during divorce proceedings.',
      source: 'Bar & Bench',
      date: 'October 26, 2025',
      imageUrl:
          'https://images.unsplash.com/photo-1617203443952-6d2619f7ff4e?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fGxhd3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=900',
    ),
    NewsArticle(
      id: '2',
      title: 'Supreme Court passes new ruling on digital privacy',
      summary:
          'The Supreme Court has expanded the scope of digital privacy, impacting all tech companies operating in India...',
      body:
          'The Supreme Court, in a landmark judgment today, has expanded the scope of digital privacy under Article 21. The ruling, which came from a five-judge bench, mandates that all technology companies operating in India must provide clearer data usage policies and obtain explicit user consent before collecting any personal information. This decision is expected to have far-reaching consequences for social media platforms and data brokers.',
      source: 'Legal Times India',
      date: 'October 28, 2025',
      imageUrl:
          'https://images.unsplash.com/photo-1554995207-c18c203602cb?q=80&w=2070&auto=format&fit=crop',
    ),
    NewsArticle(
      id: '3',
      title: 'New Amendment to IPC Section 304A (Causing Death by Negligence)',
      summary:
          'Parliament has increased the penalty for causing death by negligence, particularly in rash driving cases...',
      body:
          'In response to rising public concern over rash driving incidents, Parliament has passed an amendment to Section 304A of the Indian Penal Code. The new law increases the maximum imprisonment from two years to five years and introduces a significant mandatory fine. Legal experts believe this will act as a stronger deterrent.',
      source: 'The Hindu',
      date: 'October 27, 2025',
      imageUrl:
          'https://images.unsplash.com/photo-1436450412740-6b988f486c6b?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxhd3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=900',
    ),
    NewsArticle(
      id: '4',
      title: 'Family Law: New Guidelines for Child Custody Battles',
      summary:
          'The High Court of Delhi has issued new, child-centric guidelines for judges presiding over custody battles...',
      body:
          'The High Court of Delhi has issued a comprehensive set of child-centric guidelines for family courts. These guidelines emphasize the "best interests of the child" above all, encouraging mandatory mediation and the appointment of child psychologists in contested cases. This move is aimed at reducing the trauma children face during divorce proceedings.',
      source: 'Bar & Bench',
      date: 'October 26, 2025',
      imageUrl:
          'https://images.unsplash.com/photo-1555212697-194d092e3b8f?q=80&w=1974&auto=format&fit=crop',
    ),
    NewsArticle(
      id: '5',
      title: 'Supreme Court passes new ruling on digital privacy',
      summary:
          'The Supreme Court has expanded the scope of digital privacy, impacting all tech companies operating in India...',
      body:
          'The Supreme Court, in a landmark judgment today, has expanded the scope of digital privacy under Article 21. The ruling, which came from a five-judge bench, mandates that all technology companies operating in India must provide clearer data usage policies and obtain explicit user consent before collecting any personal information. This decision is expected to have far-reaching consequences for social media platforms and data brokers.',
      source: 'Legal Times India',
      date: 'October 28, 2025',
      imageUrl:
          'https://images.unsplash.com/photo-1554995207-c18c203602cb?q=80&w=2070&auto=format&fit=crop',
    ),
    NewsArticle(
      id: '6',
      title: 'New Amendment to IPC Section 304A (Causing Death by Negligence)',
      summary:
          'Parliament has increased the penalty for causing death by negligence, particularly in rash driving cases...',
      body:
          'In response to rising public concern over rash driving incidents, Parliament has passed an amendment to Section 304A of the Indian Penal Code. The new law increases the maximum imprisonment from two years to five years and introduces a significant mandatory fine. Legal experts believe this will act as a stronger deterrent.',
      source: 'The Hindu',
      date: 'October 27, 2025',
      imageUrl:
          'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGxhd3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=900',
    ),
    NewsArticle(
      id: '7',
      title: 'Family Law: New Guidelines for Child Custody Battles',
      summary:
          'The High Court of Delhi has issued new, child-centric guidelines for judges presiding over custody battles...',
      body:
          'The High Court of Delhi has issued a comprehensive set of child-centric guidelines for family courts. These guidelines emphasize the "best interests of the child" above all, encouraging mandatory mediation and the appointment of child psychologists in contested cases. This move is aimed at reducing the trauma children face during divorce proceedings.',
      source: 'Bar & Bench',
      date: 'October 26, 2025',
      imageUrl:
          // 'https://images.unsplash.com/photo-1555212697-194d092e3b8f?q=80&w=1974&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bGF3fGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=900',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    loadNews();
  }

  Future<void> loadNews() async {
    try {
      isLoading(true);
      await Future.delayed(
          const Duration(milliseconds: 800)); // Simulate loading
      newsArticles.assignAll(_sampleNews);
    } catch (e) {
      Get.snackbar('Error', 'Could not load news');
    } finally {
      isLoading(false);
    }
  }
}
