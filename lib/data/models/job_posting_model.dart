// File: /lib/data/models/job_posting_model.dart

import 'package:cloud_firestore/cloud_firestore.dart';

enum PostingType { job, internship, other }

enum LocationType { onSite, remote, hybrid }

class JobPostingModel {
  final String id; // Firestore document ID
  final String title;
  final String companyName; // Lawyer's name/firm or Citizen's name
  final String description; // Job Description (JD)
  final String location; // City or "Remote"
  final PostingType postingType;
  final LocationType locationType;
  final String?
      stipendOrSalary; // e.g., "₹10,000/month", "Competitive", "Unpaid"
  final String? duration; // e.g., "3 months", "Full-time"
  final DateTime postedDate;
  final DateTime? applicationDeadline;
  final String? requiredSkills; // Comma-separated or list
  final String? applicationInstructions; // Link or email
  final String posterUid; // Firebase Auth UID of the poster
  // final String posterRole; // Optional: 'lawyer', 'citizen'

  JobPostingModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.description,
    required this.location,
    required this.postingType,
    required this.locationType,
    this.stipendOrSalary,
    this.duration,
    required this.postedDate,
    this.applicationDeadline,
    this.requiredSkills,
    this.applicationInstructions,
    required this.posterUid,
    // this.posterRole,
  });

  // Convert to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'companyName': companyName,
      'description': description,
      'location': location,
      'postingType': postingType.name, // Store enum name as string
      'locationType': locationType.name, // Store enum name as string
      'stipendOrSalary': stipendOrSalary,
      'duration': duration,
      'postedDate':
          Timestamp.fromDate(postedDate), // Store as Firestore Timestamp
      'applicationDeadline': applicationDeadline != null
          ? Timestamp.fromDate(applicationDeadline!)
          : null,
      'requiredSkills': requiredSkills,
      'applicationInstructions': applicationInstructions,
      'posterUid': posterUid,
      // 'posterRole': posterRole,
    };
  }

  // Create from Firestore DocumentSnapshot
  factory JobPostingModel.fromSnapshot(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return JobPostingModel(
      id: doc.id,
      title: data['title'] ?? '',
      companyName: data['companyName'] ?? '',
      description: data['description'] ?? '',
      location: data['location'] ?? '',
      postingType: PostingType.values.firstWhere(
        (e) => e.name == data['postingType'],
        orElse: () => PostingType.other, // Default if invalid
      ),
      locationType: LocationType.values.firstWhere(
        (e) => e.name == data['locationType'],
        orElse: () => LocationType.onSite, // Default
      ),
      stipendOrSalary: data['stipendOrSalary'] as String?,
      duration: data['duration'] as String?,
      postedDate:
          (data['postedDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      applicationDeadline:
          (data['applicationDeadline'] as Timestamp?)?.toDate(),
      requiredSkills: data['requiredSkills'] as String?,
      applicationInstructions: data['applicationInstructions'] as String?,
      posterUid: data['posterUid'] ?? '',
      // posterRole: data['posterRole'] as String?,
    );
  }

  // Helper getters for display
  String get postingTypeDisplay {
    switch (postingType) {
      case PostingType.job:
        return 'Job';
      case PostingType.internship:
        return 'Internship';
      case PostingType.other:
        return 'Opportunity';
    }
  }

  String get locationTypeDisplay {
    switch (locationType) {
      case LocationType.onSite:
        return location; // Show city for on-site
      case LocationType.remote:
        return 'Remote';
      case LocationType.hybrid:
        return 'Hybrid ($location)';
    }
  }
}
