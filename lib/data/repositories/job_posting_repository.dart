// File: /lib/data/repositories/job_posting_repository.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:legal_helper/data/models/job_posting_model.dart';

class JobPostingRepository {
  final CollectionReference _postingsCollection =
      FirebaseFirestore.instance.collection('jobPostings');

  // Add a new job posting
  Future<void> addPosting(JobPostingModel posting) async {
    try {
      await _postingsCollection.add(posting.toJson());
    } catch (e) {
      print("Error adding job posting: $e");
      throw Exception('Failed to post opportunity.');
    }
  }

  // Fetch all job postings (ordered by posted date descending)
  Stream<List<JobPostingModel>> getAllPostingsStream() {
    try {
      return _postingsCollection
          .orderBy('postedDate', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => JobPostingModel.fromSnapshot(doc))
            .toList();
      });
    } catch (e) {
      print("Error fetching job postings: $e");
      // Return an empty stream on error or rethrow
      return Stream.value([]);
      // Or: throw Exception('Failed to fetch opportunities.');
    }
  }

  // --- Optional: Add methods for updating or deleting postings ---
  // Future<void> updatePosting(JobPostingModel posting) async { ... }
  // Future<void> deletePosting(String postingId) async { ... }
}
