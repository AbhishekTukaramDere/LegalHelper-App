// lib/data/models/lawyer_case-model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

enum CaseStatus { active, closed, pending, withdrawn } // Keep enum as is

// RENAME the class here
class LawyerCaseModel {
  // <--- RENAMED from CaseModel
  final String id; // Firestore document ID [cite: 2700]
  final String
      title; // e.g., "State vs. Client Name" or "Property Dispute" [cite: 2700]
  final String clientName; // [cite: 2700]
  final String caseType; // e.g., "Criminal", "Civil", "Family" [cite: 2701]
  final CaseStatus status; // [cite: 2701]
  final DateTime createdDate; // [cite: 2701]
  final DateTime? nextHearingDate; // [cite: 2701]
  final String lawyerUid; // UID of the lawyer handling the case [cite: 2702]
  final String? description; // Optional details [cite: 2702]

  // RENAME the constructor
  LawyerCaseModel({
    // <--- RENAMED from CaseModel
    required this.id,
    required this.title,
    required this.clientName,
    required this.caseType,
    required this.status,
    required this.createdDate,
    this.nextHearingDate,
    required this.lawyerUid,
    this.description,
  }); // [cite: 2703]

  // Convert to JSON for Firestore [cite: 2704]
  Map<String, dynamic> toJson() {
    // [cite: 2704]
    return {
      // [cite: 2704]
      'title': title,
      'clientName': clientName,
      'caseType': caseType,
      'status': status.name, // Store enum name
      'createdDate': Timestamp.fromDate(createdDate),
      'nextHearingDate': nextHearingDate != null
          ? Timestamp.fromDate(nextHearingDate!)
          : null, // [cite: 2705]
      'lawyerUid': lawyerUid,
      'description': description,
    }; // [cite: 2705]
  } // [cite: 2706]

  // RENAME the factory constructor
  // Create from Firestore DocumentSnapshot [cite: 2706]
  factory LawyerCaseModel.fromSnapshot(DocumentSnapshot doc) {
    // <--- RENAMED from CaseModel
    Map<String, dynamic> data =
        doc.data() as Map<String, dynamic>; // [cite: 2706]
    // RENAME the return type
    return LawyerCaseModel(
      // <--- RENAMED from CaseModel [cite: 2707]
      id: doc.id,
      title: data['title'] ?? 'Untitled Case',
      clientName: data['clientName'] ?? 'Unknown Client',
      caseType: data['caseType'] ?? 'General',
      status: CaseStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => CaseStatus.pending, // Default status
      ),
      createdDate:
          (data['createdDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      nextHearingDate:
          (data['nextHearingDate'] as Timestamp?)?.toDate(), // [cite: 2708]
      lawyerUid: data['lawyerUid'] ?? '',
      description: data['description'] as String?,
    ); // [cite: 2708]
  } // [cite: 2709]
}

// NOTE: The previous CaseModel seemed to be for Law Library items. [cite: 2709]
// This is a new model specifically for lawyer's cases. [cite: 2710]
// You might need to rename
// the old one (e.g., LawLibraryItemModel) if you keep both. [cite: 2711]
