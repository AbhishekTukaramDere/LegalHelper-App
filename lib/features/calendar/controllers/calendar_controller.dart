// lib/features/calendar/controllers/calendar_controller.dart
import 'dart:async';
import 'dart:collection'; // For LinkedHashMap needed by TableCalendar
import 'package:flutter/material.dart'; // For TimeOfDay
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/appointment_model.dart';
import 'package:legal_helper/data/repositories/appointment_repository.dart';
import 'package:legal_helper/data/repositories/auth_repository.dart';
import 'package:legal_helper/features/calendar/widget/add_edit_appointment_dialog.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../data/models/appointment_model.dart';

// Helper extension for DateTime comparison (ignoring time)
extension DateOnlyCompare on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}

class CalendarController extends GetxController {
  final AppointmentRepository _appointmentRepository = AppointmentRepository();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final Rx<DateTime> focusedDay = DateTime.now().obs;
  final Rx<DateTime?> selectedDay = DateTime.now().obs;
  final Rx<CalendarFormat> calendarFormat = CalendarFormat.month.obs;
  // Store events fetched from Firestore, mapped by day
  // Using LinkedHashMap helps maintain order and is required by TableCalendar
  final Rx<LinkedHashMap<DateTime, List<AppointmentModel>>> events =
      Rx<LinkedHashMap<DateTime, List<AppointmentModel>>>(
          LinkedHashMap<DateTime, List<AppointmentModel>>(
    equals: isSameDay, // Use isSameDay for date comparisons
    hashCode: (key) => key.day * 1000000 + key.month * 10000 + key.year,
  ));

  // --- Selected Day's Appointments ---
  // A reactive list containing appointments ONLY for the selectedDay
  final RxList<AppointmentModel> selectedDayAppointments =
      <AppointmentModel>[].obs;

  // --- UI State & Data ---
  final isLoading = true.obs; // Tracks initial loading
  final RxString currentLawyerUid = ''.obs;
  StreamSubscription? _appointmentsSubscription;

  // --- Lifecycle ---
  @override
  void onInit() {
    super.onInit();
    _fetchLawyerUidAndListen();

    // --- CORRECTED LISTENER SETUP ---
    // Use separate `ever` listeners for each Rx variable.
    ever(selectedDay, (_) => _updateSelectedDayAppointments());
    ever(events, (_) => _updateSelectedDayAppointments());
    // --- END OF CORRECTION ---
  }

  @override
  void onClose() {
    _appointmentsSubscription?.cancel();
    super.onClose();
  }

  // --- Initialization ---
  void _fetchLawyerUidAndListen() {
    final user = _authRepository.currentFirebaseUser;
    if (user != null) {
      currentLawyerUid.value = user.uid;
      // Initial fetch for the current view (e.g., current month)
      final firstDay = _getFirstDayOfMonth(focusedDay.value);
      final lastDay = _getLastDayOfMonth(focusedDay.value);
      _fetchAppointmentsForRange(
          firstDay, lastDay); // Fetch for initial month view
    } else {
      isLoading.value = false;
      Get.snackbar('Error', 'User not logged in.',
          snackPosition: SnackPosition.BOTTOM);
      // Optional: Redirect to login
    }
  }

  // --- Data Fetching & Listening ---
  // Fetches appointments for the visible range and updates the events map
  void _fetchAppointmentsForRange(DateTime first, DateTime last) {
    if (currentLawyerUid.isEmpty) return;
    isLoading.value = true; // Show loading when fetching new range
    _appointmentsSubscription?.cancel(); // Cancel previous range listener

    _appointmentsSubscription = _appointmentRepository
        .getAppointmentsForRangeStream(currentLawyerUid.value, first, last)
        .listen((appointmentList) {
      // Process the fetched appointments into the events map
      final newEvents = LinkedHashMap<DateTime, List<AppointmentModel>>(
        equals: isSameDay,
        hashCode: (key) => key.day * 1000000 + key.month * 10000 + key.year,
      );
      for (var appt in appointmentList) {
        // Normalize the date to midnight UTC for map key consistency
        final dayKey = DateTime.utc(appt.startDateTime.year,
            appt.startDateTime.month, appt.startDateTime.day);
        if (newEvents[dayKey] == null) {
          newEvents[dayKey] = [];
        }
        newEvents[dayKey]!.add(appt);
      }
      // Sort appointments within each day by start time
      newEvents.forEach((day, appointments) {
        appointments.sort((a, b) => a.startDateTime.compareTo(b.startDateTime));
      });

      events.value = newEvents; // Update the reactive events map
      // Don't explicitly call _updateSelectedDayAppointments here,
      // the `ever(events, ...)` listener will trigger it automatically.
      isLoading.value = false; // Hide loading after processing
    }, onError: (error) {
      print("Error fetching appointments range: $error");
      isLoading.value = false;
      Get.snackbar('Error', 'Could not load appointments.',
          snackPosition: SnackPosition.BOTTOM);
    });
  }

  // --- Calendar Event Handlers ---

  // Called when a day is selected on the calendar
  void onDaySelected(DateTime selected, DateTime focused) {
    // Check if the selected day is already the current selectedDay.value
    // Use `isSameDay` utility for comparison, accounting for potential null value.
    bool alreadySelected =
        selectedDay.value != null && isSameDay(selectedDay.value!, selected);

    if (!alreadySelected) {
      selectedDay.value = selected; // Update the selected day
      focusedDay.value =
          focused; // Update the focused day if needed (TableCalendar manages focus)
      // The `ever(selectedDay, ...)` listener will automatically call _updateSelectedDayAppointments.
    }
  }

  // Called when the visible month/week changes
  void onPageChanged(DateTime focused) {
    focusedDay.value = focused; // Update the focused day
    // Fetch appointments for the new visible range based on calendar format
    DateTime firstDay;
    DateTime lastDay;

    // Calculate range based on current format (could also use TableCalendar's internal range)
    // This is a simplified approach assuming month view primarily
    firstDay = _getFirstDayOfMonth(focused);
    lastDay = _getLastDayOfMonth(focused);

    _fetchAppointmentsForRange(
        firstDay, lastDay); // Fetch data for the new range
  }

  // Called when the calendar format changes (month, week, 2 weeks)
  void onFormatChanged(CalendarFormat format) {
    if (calendarFormat.value != format) {
      calendarFormat.value = format;
      // Optionally trigger data fetch if the range logic needs adjustment for week/2-week view
      // onPageChanged(focusedDay.value); // Re-fetch based on the new format's visible range might be needed
    }
  }

  // Provides the list of appointments for a given day to TableCalendar
  List<AppointmentModel> getEventsForDay(DateTime day) {
    // Normalize day to UTC midnight for consistent map lookup
    final dayKey = DateTime.utc(day.year, day.month, day.day);
    return events.value[dayKey] ?? []; // Return empty list if no events
  }

  // Updates the reactive list `selectedDayAppointments` based on the current `selectedDay`
  void _updateSelectedDayAppointments() {
    if (selectedDay.value != null) {
      // Normalize selectedDay to UTC midnight for map lookup
      final dayKey = DateTime.utc(selectedDay.value!.year,
          selectedDay.value!.month, selectedDay.value!.day);
      // Assign the list from events map (or empty list if null) to selectedDayAppointments
      selectedDayAppointments.assignAll(events.value[dayKey] ?? []);
    } else {
      // If no day is selected, clear the list
      selectedDayAppointments.clear();
    }
  }

  // --- Appointment Actions ---

  // Opens the Add/Edit Appointment Dialog
  void openAddEditAppointmentDialog({AppointmentModel? appointment}) async {
    // Determine initial values for the dialog
    DateTime initialDate =
        selectedDay.value ?? DateTime.now(); // Use selected day or today
    AppointmentModel? result = await Get.dialog<AppointmentModel>(
      AddEditAppointmentDialog(
        initialAppointment:
            appointment, // Pass existing appointment for editing, or null for new
        selectedDate: initialDate, // Pass the currently selected calendar date
        lawyerUid: currentLawyerUid.value, // Pass the lawyer's UID
      ),
      barrierDismissible: false, // Prevent dismissing by tapping outside
    );

    if (result != null) {
      // User saved the appointment (either added or updated)
      _showSuccessSnackbar(appointment == null
          ? 'Appointment scheduled successfully!'
          : 'Appointment updated successfully!');
      // Data will refresh via the stream listener, no manual refetch needed usually.
      // If Firestore updates are slow, uncommenting the line below might help,
      // but it causes an extra read.
      // _fetchAppointmentsForRange(_getFirstDayOfMonth(focusedDay.value), _getLastDayOfMonth(focusedDay.value));
    }
  }

  // Deletes an appointment with confirmation
  void deleteAppointmentWithConfirmation(AppointmentModel appointment) {
    Get.defaultDialog(
      title: 'Delete Appointment?',
      // Provide clear context about which appointment is being deleted
      middleText:
          'Are you sure you want to delete the appointment with "${appointment.clientName}" on ${DateFormat('dd MMM @ hh:mm a').format(appointment.startDateTime)}?',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: AppColors.error, // Use error color for delete button
      onConfirm: () async {
        Get.back(); // Close the confirmation dialog
        isLoading.value = true; // Show a loading indicator
        try {
          // Call repository to delete the appointment from Firestore
          await _appointmentRepository.deleteAppointment(
              currentLawyerUid.value, appointment.id);
          _showSuccessSnackbar('Appointment deleted successfully.');
          // The UI will update automatically because the stream listener
          // will receive the updated data from Firestore.
        } catch (e) {
          // Show error message if deletion fails
          _showErrorSnackbar('Failed to delete appointment: ${e.toString()}');
        } finally {
          isLoading.value = false; // Hide loading indicator
        }
      },
      onCancel: () {}, // No action needed if cancelled
    );
  }

  // --- Dialog/Snackbar Helpers ---
  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success,
      colorText: Colors.white,
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
    );
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: Colors.white,
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
    );
  }

  // --- Helper Methods ---
  // Gets the first day of the month (at UTC midnight)
  DateTime _getFirstDayOfMonth(DateTime date) {
    return DateTime.utc(date.year, date.month, 1);
  }

  // Gets the last moment of the last day of the month (at UTC)
  DateTime _getLastDayOfMonth(DateTime date) {
    // Go to the first day of the next month, then subtract a microsecond
    // Use UTC to ensure consistency with Firestore Timestamps if needed
    return DateTime.utc(date.year, date.month + 1, 1)
        .subtract(const Duration(microseconds: 1));
    // Alternative: Calculate last day number and set time
    // final lastDayOfMonth = DateTime(date.year, date.month + 1, 0).day;
    // return DateTime.utc(date.year, date.month, lastDayOfMonth, 23, 59, 59, 999);
  }
}
