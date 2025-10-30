// lib/data/models/news_article_model.dart
class NewsArticle {
  final String id;
  final String title;
  final String summary;
  final String body;
  final String source;
  final String date;
  final String imageUrl;

  NewsArticle({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.source,
    required this.date,
    required this.imageUrl,
  });
}
