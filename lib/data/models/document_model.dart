class DocumentModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String fileType;
  final bool isPremium;
  final int downloadCount;

  DocumentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.fileType,
    this.isPremium = false,
    this.downloadCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'fileType': fileType,
      'isPremium': isPremium,
      'downloadCount': downloadCount,
    };
  }

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      fileType: json['fileType'] as String,
      isPremium: json['isPremium'] as bool? ?? false,
      downloadCount: json['downloadCount'] as int? ?? 0,
    );
  }
}
