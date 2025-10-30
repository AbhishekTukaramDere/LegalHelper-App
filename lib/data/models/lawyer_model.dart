// File: /lib/data/models/lawyer_model.dart

class LawyerModel {
  final String id;
  final String name;
  final String specialization;
  final String city;
  final int experience;
  final double rating;
  final int cases;
  final String? photoUrl; // Optional image URL
  final String? phone; // Added
  final String? email; // Added
  final String? address; // Added
  final String? bio; // Added short description

  LawyerModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.city,
    required this.experience,
    required this.rating,
    required this.cases,
    this.photoUrl,
    this.phone, // Added
    this.email, // Added
    this.address, // Added
    this.bio, // Added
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
      'phone': phone, // Added
      'email': email, // Added
      'address': address, // Added
      'bio': bio, // Added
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
      phone: json['phone'] as String?, // Added
      email: json['email'] as String?, // Added
      address: json['address'] as String?, // Added
      bio: json['bio'] as String?, // Added
    );
  }
}
