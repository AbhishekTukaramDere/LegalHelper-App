// File: lib/data/models/invoice_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

enum InvoiceStatus { pending, partiallyPaid, paid, cancelled }

class InvoiceModel {
  final String id; // Firestore document ID
  final String clientId;
  final String clientName; // Denormalized for easier display
  final String purpose; // Description of service/bill
  final double totalAmount;
  final double amountPaid;
  final DateTime issueDate;
  final DateTime? dueDate;
  final InvoiceStatus status;
  final String? notes;

  double get amountDue => totalAmount - amountPaid;

  InvoiceModel({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.purpose,
    required this.totalAmount,
    this.amountPaid = 0.0,
    required this.issueDate,
    this.dueDate,
    this.status = InvoiceStatus.pending,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'clientId': clientId,
      'clientName': clientName,
      'purpose': purpose,
      'totalAmount': totalAmount,
      'amountPaid': amountPaid,
      'issueDate': Timestamp.fromDate(issueDate),
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'status': status.name, // Store enum name as string
      'notes': notes,
    };
  }

  factory InvoiceModel.fromSnapshot(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data()! as Map<String, dynamic>;
    return InvoiceModel(
      id: doc.id,
      clientId: data['clientId'] ?? '',
      clientName: data['clientName'] ?? 'Unknown Client',
      purpose: data['purpose'] ?? 'No Purpose Provided',
      totalAmount: (data['totalAmount'] as num?)?.toDouble() ?? 0.0,
      amountPaid: (data['amountPaid'] as num?)?.toDouble() ?? 0.0,
      issueDate: (data['issueDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      dueDate: (data['dueDate'] as Timestamp?)?.toDate(),
      status: InvoiceStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => InvoiceStatus.pending,
      ),
      notes: data['notes'] as String?,
    );
  }

  // Helper for creating updated instances
  InvoiceModel copyWith({
    String? id,
    String? clientId,
    String? clientName,
    String? purpose,
    double? totalAmount,
    double? amountPaid,
    DateTime? issueDate,
    DateTime? dueDate,
    InvoiceStatus? status,
    String? notes,
  }) {
    return InvoiceModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      purpose: purpose ?? this.purpose,
      totalAmount: totalAmount ?? this.totalAmount,
      amountPaid: amountPaid ?? this.amountPaid,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }
}
