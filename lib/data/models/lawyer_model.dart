class LawyerModel {
  final String id;
  final String name;
  final String specialization;
  final String city;
  final int experience;
  final double rating;
  final int cases;
  final String? photoUrl;

  LawyerModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.city,
    required this.experience,
    required this.rating,
    required this.cases,
    this.photoUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'city': city,
      'experience': experience,
      'rating': rating,
      'cases': cases,
      'photoUrl': photoUrl,
    };
  }

  factory LawyerModel.fromJson(Map<String, dynamic> json) {
    return LawyerModel(
      id: json['id'] as String,
      name: json['name'] as String,
      specialization: json['specialization'] as String,
      city: json['city'] as String,
      experience: json['experience'] as int,
      rating: (json['rating'] as num).toDouble(),
      cases: json['cases'] as int,
      photoUrl: json['photoUrl'] as String?,
    );
  }
}
