// File: /Users/abhishekdere/Aniket_Waste/Aniket_new/legal_helper/lib/data/models/case_model.dart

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

  // Convert to JSON for Firestore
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

  // Create from JSON from Firestore
  factory CaseModel.fromJson(Map<String, dynamic> json) {
    return CaseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      court: json['court'] as String,
      date: DateTime.parse(json['date'] as String),
      verdict: json['verdict'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              [],
    );
  }

  // Copy with method for updates
  CaseModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? court,
    DateTime? date,
    String? verdict,
    List<String>? tags,
  }) {
    return CaseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      court: court ?? this.court,
      date: date ?? this.date,
      verdict: verdict ?? this.verdict,
      tags: tags ?? this.tags,
    );
  }

  @override
  String toString() {
    return 'CaseModel(id: $id, title: $title, category: $category, court: $court, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CaseModel &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.category == category &&
        other.court == court &&
        other.date == date &&
        other.verdict == verdict;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        category.hashCode ^
        court.hashCode ^
        date.hashCode ^
        verdict.hashCode;
  }
}
