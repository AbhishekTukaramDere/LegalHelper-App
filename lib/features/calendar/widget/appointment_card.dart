// lib/features/calendar/widgets/appointment_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/appointment_model.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final VoidCallback onTap; // For editing
  final VoidCallback onDelete; // For deleting

  const AppointmentCard({
    Key? key,
    required this.appointment,
    required this.onTap,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusInfo = _getStatusInfo(appointment.status);
    final typeInfo = _getTypeInfo(appointment.type);

    // Format start and end times
    final String startTime =
        DateFormat('hh:mm a').format(appointment.startDateTime);
    final String endTime =
        DateFormat('hh:mm a').format(appointment.endDateTime);
    final String timeRange = '$startTime - $endTime';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1.5,
      shadowColor: theme.shadowColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap, // Allow editing by tapping the card
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon representing appointment type
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: typeInfo['color']!.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child:
                    Icon(typeInfo['icon'], color: typeInfo['color'], size: 24),
              ),
              const SizedBox(width: 12),
              // Appointment Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.clientName, // Display client/event name
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Time Range
                    Row(
                      children: [
                        Icon(Icons.access_time_filled,
                            size: 14, color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text(
                          timeRange,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: theme.colorScheme.secondary),
                        ),
                      ],
                    ),
                    // Location (if available)
                    if (appointment.location != null &&
                        appointment.location!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,
                              size: 14, color: theme.colorScheme.secondary),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              appointment.location!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.secondary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    // Notes (if available) - potentially truncated
                    if (appointment.notes != null &&
                        appointment.notes!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        "Notes: ${appointment.notes!}",
                        style: theme.textTheme.bodySmall?.copyWith(
                            color:
                                theme.colorScheme.secondary.withOpacity(0.8)),
                        maxLines: 1, // Show only one line preview
                        overflow: TextOverflow.ellipsis,
                      ),
                    ]
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Status Chip and Delete Button
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusInfo['color']!.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      statusInfo['text']!,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: statusInfo['color'],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8), // Spacer
                  // Delete Button (subtle)
                  IconButton(
                    icon: Icon(Icons.delete_outline,
                        color: AppColors.error, size: 20),
                    tooltip: 'Delete Appointment',
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    splashRadius: 18,
                    onPressed: onDelete,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper to get status text and color
  Map<String, dynamic> _getStatusInfo(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.completed:
        return {'text': 'COMPLETED', 'color': AppColors.success};
      case AppointmentStatus.cancelled:
        return {'text': 'CANCELLED', 'color': AppColors.textTertiary};
      case AppointmentStatus.rescheduled:
        return {'text': 'RESCHEDULED', 'color': AppColors.info};
      case AppointmentStatus.upcoming:
      default:
        return {'text': 'UPCOMING', 'color': AppColors.warning};
    }
  }

  // Helper to get type icon and color
  Map<String, dynamic> _getTypeInfo(AppointmentType type) {
    switch (type) {
      case AppointmentType.consultation:
        return {
          'icon': Icons.person_pin_outlined,
          'color': AppColors.primaryBlue
        };
      case AppointmentType.hearing:
        return {'icon': Icons.gavel_outlined, 'color': AppColors.lawyerColor};
      case AppointmentType.meeting:
        return {'icon': Icons.group_outlined, 'color': AppColors.citizenColor};
      case AppointmentType.documentation:
        return {'icon': Icons.description_outlined, 'color': AppColors.warning};
      case AppointmentType.call:
        return {'icon': Icons.call_outlined, 'color': AppColors.info};
      case AppointmentType.other:
      default:
        return {
          'icon': Icons.event_note_outlined,
          'color': AppColors.textTertiary
        };
    }
  }
}
