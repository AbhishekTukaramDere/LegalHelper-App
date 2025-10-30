// File: lib/data/models/client_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class ClientModel {
  final String id; // Firestore document ID
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final DateTime createdAt;
  // Note: Balance is calculated dynamically, not stored directly here

  ClientModel({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory ClientModel.fromSnapshot(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data()! as Map<String, dynamic>;
    return ClientModel(
      id: doc.id,
      name: data['name'] ?? 'Unknown Client',
      email: data['email'] as String?,
      phone: data['phone'] as String?,
      address: data['address'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
