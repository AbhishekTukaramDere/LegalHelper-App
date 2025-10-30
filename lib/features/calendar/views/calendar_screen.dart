// lib/features/calendar/views/calendar_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/features/calendar/widget/appointment_card.dart';
import 'package:table_calendar/table_calendar.dart';

import '../controllers/calendar_controller.dart';

class CalendarScreen extends GetView<CalendarController> {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize controller (if not using bindings elsewhere)
    // Get.put(CalendarController());
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: AppColors.success, // Match feature color
        foregroundColor: AppColors.textWhite,
        title: const Text('Calendar & Scheduling'),
        actions: [
          // Add Appointment Button
          IconButton(
            tooltip: 'Schedule New Appointment',
            onPressed: () => controller.openAddEditAppointmentDialog(),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          // --- TableCalendar Widget ---
          Obx(
            // Make the calendar itself reactive to controller changes
            () => TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: controller.focusedDay.value,
              selectedDayPredicate: (day) =>
                  isSameDay(controller.selectedDay.value, day),
              calendarFormat: controller.calendarFormat.value,
              eventLoader: controller
                  .getEventsForDay, // Function to load events for each day
              startingDayOfWeek: StartingDayOfWeek.monday, // Or sunday

              // --- Calendar Styling ---
              calendarStyle: CalendarStyle(
                // Use default contrast background
                outsideDaysVisible:
                    false, // Hide days outside the current month
                selectedDecoration: BoxDecoration(
                  color: AppColors.success, // Use theme color for selection
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.3), // Highlight today
                  shape: BoxShape.circle,
                ),
                markerDecoration: BoxDecoration(
                  // Style for event markers (dots)
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
                // Adjust marker size/position if needed
                markersMaxCount: 1, // Show max 1 dot even if multiple events
              ),
              headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonVisible:
                    true, // Show button to change format (Month/Week)
                formatButtonShowsNext: false,
                titleTextStyle: TextStyle(
                    fontSize: 18.0, color: theme.colorScheme.onSurface),
                formatButtonDecoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                formatButtonTextStyle: TextStyle(color: AppColors.success),
                leftChevronIcon: Icon(Icons.chevron_left,
                    color: theme.colorScheme.onSurface),
                rightChevronIcon: Icon(Icons.chevron_right,
                    color: theme.colorScheme.onSurface),
              ),

              // --- Calendar Callbacks ---
              onDaySelected: controller.onDaySelected,
              onFormatChanged: controller.onFormatChanged,
              onPageChanged: controller.onPageChanged,
            ),
          ),

          const Divider(height: 1, thickness: 1), // Separator

          // --- Selected Day's Appointments List ---
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Obx(() => Text(
                  DateFormat('EEEE, MMMM d, yyyy')
                      .format(controller.selectedDay.value ?? DateTime.now()),
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                )),
          ),
          Expanded(
            child: Obx(() {
              // Show loading indicator when fetching initially or for a new range
              if (controller.isLoading.value &&
                  controller.selectedDayAppointments.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              // Show empty state if no appointments for the selected day
              if (controller.selectedDayAppointments.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.event_busy_outlined,
                            size: 60,
                            color:
                                theme.colorScheme.secondary.withOpacity(0.5)),
                        const SizedBox(height: 16),
                        Text(
                          'No appointments scheduled for this day.',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.secondary),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        TextButton.icon(
                          icon: const Icon(Icons.add_circle_outline),
                          label: const Text('Schedule One'),
                          onPressed: () =>
                              controller.openAddEditAppointmentDialog(),
                        )
                      ],
                    ),
                  ),
                );
              }
              // Display the list of appointments using AppointmentCard
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: controller.selectedDayAppointments.length,
                itemBuilder: (context, index) {
                  final appointment = controller.selectedDayAppointments[index];
                  return AppointmentCard(
                    appointment: appointment,
                    onTap: () => controller.openAddEditAppointmentDialog(
                        appointment: appointment), // Edit on tap
                    onDelete: () =>
                        controller.deleteAppointmentWithConfirmation(
                            appointment), // Delete action
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
