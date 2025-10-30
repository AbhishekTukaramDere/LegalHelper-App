// lib/data/repositories/case_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';

// Import the RENAMED model for lawyer cases
import 'package:legal_helper/data/models/lawyer_case-model.dart'; // Keep this import, class inside is now LawyerCaseModel

class CaseRepository {
  final CollectionReference _casesCollection = FirebaseFirestore.instance
      .collection('cases'); // Use 'cases' collection [cite: 2644]

  // Get a stream of active cases count for a specific lawyer
  Stream<int> getActiveCaseCountStream(String lawyerUid) {
    try {
      return _casesCollection
          .where('lawyerUid', isEqualTo: lawyerUid)
          .where('status',
              // Use the enum from the LawyerCaseModel file
              isEqualTo: CaseStatus.active.name) // Filter by active status
          .snapshots()
          .map((snapshot) =>
              snapshot.docs.length); // Return the count [cite: 2645]
    } catch (e) {
      print("Error fetching active case count: $e"); // [cite: 2645]
      return Stream.value(0); // Return 0 on error [cite: 2646]
    }
  }

  // Optional: Method to get the full list of active cases
  // UPDATE the return type here
  Stream<List<LawyerCaseModel>> getActiveCasesStream(String lawyerUid) {
    try {
      return _casesCollection
          .where('lawyerUid', isEqualTo: lawyerUid)
          // Use the enum from the LawyerCaseModel file
          .where('status', isEqualTo: CaseStatus.active.name)
          .orderBy('createdDate', descending: true) // Example ordering
          .snapshots()
          .map((snapshot) {
        // UPDATE the class name used in fromSnapshot
        return snapshot.docs
            .map((doc) => LawyerCaseModel.fromSnapshot(doc))
            .toList(); // [cite: 2647]
      }); // [cite: 2648]
    } catch (e) {
      print("Error fetching active cases list: $e"); // [cite: 2648]
      return Stream.value([]); // [cite: 2649]
    }
  }

  // Add methods for adding, updating, deleting cases as needed
  // Example:
  // Future<void> addCase(LawyerCaseModel caseData) async {
  //   await _casesCollection.add(caseData.toJson());
  // }
}
