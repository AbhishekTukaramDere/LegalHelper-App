// lib/data/repositories/appointment_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:legal_helper/data/models/appointment_model.dart';

class AppointmentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Base collection path helper (Lawyer-specific)
  CollectionReference _getAppointmentsCollection(String lawyerUid) {
    // Path: /users/{lawyerUid}/appointments
    return _firestore
        .collection('users')
        .doc(lawyerUid)
        .collection('appointments');
  }

  // --- Read Operations ---

  // Get a stream of appointments for a specific day range (start and end of day)
  Stream<List<AppointmentModel>> getAppointmentsForDayStream(
      String lawyerUid, DateTime day) {
    try {
      DateTime startOfDay = DateTime(day.year, day.month, day.day); // 00:00:00
      DateTime endOfDay = DateTime(
          day.year, day.month, day.day, 23, 59, 59, 999); // 23:59:59.999

      Timestamp startTimestamp = Timestamp.fromDate(startOfDay);
      Timestamp endTimestamp = Timestamp.fromDate(endOfDay);

      return _getAppointmentsCollection(lawyerUid)
          // Query for appointments starting within the day
          .where('startDateTime', isGreaterThanOrEqualTo: startTimestamp)
          .where('startDateTime', isLessThanOrEqualTo: endTimestamp)
          .orderBy('startDateTime') // Order by start time
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => AppointmentModel.fromSnapshot(doc))
            .toList();
      });
    } catch (e) {
      print("Error fetching appointments for day $day: $e");
      return Stream.value([]); // Return empty list on error
    }
  }

  // Get a stream of appointments within a given date range (for TableCalendar events)
  Stream<List<AppointmentModel>> getAppointmentsForRangeStream(
      String lawyerUid, DateTime firstDay, DateTime lastDay) {
    try {
      // Adjust lastDay to include the entire day
      DateTime endOfLastDay =
          DateTime(lastDay.year, lastDay.month, lastDay.day, 23, 59, 59, 999);

      Timestamp startTimestamp = Timestamp.fromDate(firstDay);
      Timestamp endTimestamp = Timestamp.fromDate(endOfLastDay);

      return _getAppointmentsCollection(lawyerUid)
          .where('startDateTime', isGreaterThanOrEqualTo: startTimestamp)
          .where('startDateTime', isLessThanOrEqualTo: endTimestamp)
          // No need to order here if TableCalendar handles it, but good practice
          .orderBy('startDateTime')
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => AppointmentModel.fromSnapshot(doc))
            .toList();
      });
    } catch (e) {
      print("Error fetching appointments for range $firstDay - $lastDay: $e");
      return Stream.value([]);
    }
  }

  // Get a stream of upcoming appointments count for a specific lawyer (simplified)
  Stream<int> getUpcomingAppointmentCountStream(String lawyerUid) {
    try {
      final now = Timestamp.now();
      return _getAppointmentsCollection(lawyerUid)
          .where('status', isEqualTo: AppointmentStatus.upcoming.name)
          .where('startDateTime',
              isGreaterThanOrEqualTo: now) // Use startDateTime
          .snapshots()
          .map((snapshot) => snapshot.docs.length);
    } catch (e) {
      print("Error fetching upcoming appointment count: $e");
      return Stream.value(0);
    }
  }

  // --- Write Operations ---

  // Add a new appointment
  Future<DocumentReference> addAppointment(
      String lawyerUid, AppointmentModel appointment) async {
    try {
      // Ensure times are stored correctly (e.g., in UTC if needed, or local timezone)
      return await _getAppointmentsCollection(lawyerUid)
          .add(appointment.toJson());
    } catch (e) {
      print("Error adding appointment: $e");
      throw Exception('Failed to schedule appointment.');
    }
  }

  // Update an existing appointment
  Future<void> updateAppointment(
      String lawyerUid, AppointmentModel appointment) async {
    try {
      await _getAppointmentsCollection(lawyerUid)
          .doc(appointment.id)
          .update(appointment.toJson());
    } catch (e) {
      print("Error updating appointment ${appointment.id}: $e");
      throw Exception('Failed to update appointment.');
    }
  }

  // Delete an appointment
  Future<void> deleteAppointment(String lawyerUid, String appointmentId) async {
    try {
      await _getAppointmentsCollection(lawyerUid).doc(appointmentId).delete();
    } catch (e) {
      print("Error deleting appointment $appointmentId: $e");
      throw Exception('Failed to delete appointment.');
    }
  }
}
