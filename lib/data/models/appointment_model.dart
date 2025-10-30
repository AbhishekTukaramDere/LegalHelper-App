// lib/data/models/appointment_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

// Enum for Appointment Status
enum AppointmentStatus { upcoming, completed, cancelled, rescheduled }

// Enum for Appointment Type (can be customized)
enum AppointmentType {
  consultation,
  hearing,
  meeting,
  documentation,
  call,
  other
}

class AppointmentModel {
  final String id; // Firestore document ID
  final String
      clientId; // Link to the client (optional, depends on your ClientModel)
  final String clientName; // Or participant name
  final DateTime startDateTime; // Combined date and start time
  final DateTime endDateTime; // Combined date and end time
  final AppointmentType type;
  final AppointmentStatus status;
  final String lawyerUid; // UID of the lawyer associated with this appointment
  final String? notes; // Optional details about the appointment
  final String? location; // Optional: Physical location or meeting link

  AppointmentModel({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.startDateTime,
    required this.endDateTime,
    required this.type,
    this.status = AppointmentStatus.upcoming, // Default status
    required this.lawyerUid,
    this.notes,
    this.location,
  });

  // Helper to check if it's an all-day event (optional logic)
  bool get isAllDay => endDateTime.difference(startDateTime).inHours >= 23;

  // Convert to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'clientId': clientId,
      'clientName': clientName,
      'startDateTime': Timestamp.fromDate(startDateTime),
      'endDateTime': Timestamp.fromDate(endDateTime),
      'type': type.name, // Store enum name as string
      'status': status.name, // Store enum name as string
      'lawyerUid': lawyerUid,
      'notes': notes,
      'location': location,
    };
  }

  // Create from Firestore DocumentSnapshot
  factory AppointmentModel.fromSnapshot(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data()! as Map<String, dynamic>;
    return AppointmentModel(
      id: doc.id,
      clientId: data['clientId'] ?? '',
      clientName: data['clientName'] ?? 'Unknown Client/Event',
      startDateTime:
          (data['startDateTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDateTime: (data['endDateTime'] as Timestamp?)?.toDate() ??
          DateTime.now().add(const Duration(hours: 1)),
      type: AppointmentType.values.firstWhere(
        (e) => e.name == data['type'],
        orElse: () => AppointmentType.other, // Default type if not found
      ),
      status: AppointmentStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => AppointmentStatus.upcoming, // Default status
      ),
      lawyerUid: data['lawyerUid'] ?? '',
      notes: data['notes'] as String?,
      location: data['location'] as String?,
    );
  }

  // CopyWith method for easy updates
  AppointmentModel copyWith({
    String? id,
    String? clientId,
    String? clientName,
    DateTime? startDateTime,
    DateTime? endDateTime,
    AppointmentType? type,
    AppointmentStatus? status,
    String? lawyerUid,
    String? notes,
    String? location,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      type: type ?? this.type,
      status: status ?? this.status,
      lawyerUid: lawyerUid ?? this.lawyerUid,
      notes: notes ?? this.notes,
      location: location ?? this.location,
    );
  }
}
