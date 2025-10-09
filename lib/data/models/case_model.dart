class CaseModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String court;
  final DateTime date;
  final String? verdict;
  final List<String> tags;

  CaseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.court,
    required this.date,
    this.verdict,
    this.tags = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'court': court,
      'date': date.toIso8601String(),
      'verdict': verdict,
      'tags': tags,
    };
  }

  factory CaseModel.fromJson(Map<String, dynamic> json) {
    return CaseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      court: json['court'] as String,
      date: DateTime.parse(json['date'] as String),
      verdict: json['verdict'] as String?,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
    );
  }
}
