// File: lib/data/models/payment_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentModel {
  final String id; // Firestore document ID
  final String invoiceId;
  final String clientId;
  final double amount;
  final DateTime paymentDate;
  final String? method; // e.g., Cash, Bank Transfer, UPI
  final String? notes;

  PaymentModel({
    required this.id,
    required this.invoiceId,
    required this.clientId,
    required this.amount,
    required this.paymentDate,
    this.method,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'invoiceId': invoiceId,
      'clientId': clientId,
      'amount': amount,
      'paymentDate': Timestamp.fromDate(paymentDate),
      'method': method,
      'notes': notes,
    };
  }

  factory PaymentModel.fromSnapshot(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data()! as Map<String, dynamic>;
    return PaymentModel(
      id: doc.id,
      invoiceId: data['invoiceId'] ?? '',
      clientId: data['clientId'] ?? '',
      amount: (data['amount'] as num?)?.toDouble() ?? 0.0,
      paymentDate:
          (data['paymentDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      method: data['method'] as String?,
      notes: data['notes'] as String?,
    );
  }
}
