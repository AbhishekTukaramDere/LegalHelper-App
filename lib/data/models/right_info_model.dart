// File: /lib/data/models/right_info_model.dart

class RightInfo {
  final String id;
  final String title;
  final String description; // Detailed explanation
  final String
      category; // Citizen, Student, Lawyer, Employee, Business, Employer
  final List<String>? relevantActs; // Optional: List of relevant laws/articles
  final List<String>? keyPoints; // Optional: Bullet points summary

  RightInfo({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.relevantActs,
    this.keyPoints,
  });

  // Optional: Convert to JSON (if needed for API/database)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'relevantActs': relevantActs,
      'keyPoints': keyPoints,
    };
  }

  // Optional: Create from JSON
  factory RightInfo.fromJson(Map<String, dynamic> json) {
    return RightInfo(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      relevantActs: (json['relevantActs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      keyPoints: (json['keyPoints'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}
