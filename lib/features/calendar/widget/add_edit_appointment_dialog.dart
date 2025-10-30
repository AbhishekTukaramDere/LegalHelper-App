// lib/features/calendar/widgets/add_edit_appointment_dialog.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/appointment_model.dart';
import 'package:legal_helper/data/repositories/appointment_repository.dart';

class AddEditAppointmentDialog extends StatefulWidget {
  final AppointmentModel? initialAppointment; // Pass null for adding new
  final DateTime selectedDate; // Pre-fill date from calendar
  final String lawyerUid;

  const AddEditAppointmentDialog({
    Key? key,
    this.initialAppointment,
    required this.selectedDate,
    required this.lawyerUid,
  }) : super(key: key);

  @override
  _AddEditAppointmentDialogState createState() =>
      _AddEditAppointmentDialogState();
}

class _AddEditAppointmentDialogState extends State<AddEditAppointmentDialog> {
  final _formKey = GlobalKey<FormState>();
  final AppointmentRepository _repository = AppointmentRepository();

  // Form field controllers
  late TextEditingController _clientNameController;
  late TextEditingController _notesController;
  late TextEditingController _locationController;

  // State variables
  late DateTime _selectedDate;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  AppointmentType _selectedType = AppointmentType.consultation; // Default
  AppointmentStatus _selectedStatus = AppointmentStatus.upcoming; // Default
  bool _isLoading = false;
  bool get _isEditing => widget.initialAppointment != null;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate;

    if (_isEditing) {
      // Initialize with existing appointment data
      final appt = widget.initialAppointment!;
      _clientNameController = TextEditingController(text: appt.clientName);
      _notesController = TextEditingController(text: appt.notes ?? '');
      _locationController = TextEditingController(text: appt.location ?? '');
      _selectedDate = appt.startDateTime; // Use the actual appointment date
      _startTime = TimeOfDay.fromDateTime(appt.startDateTime);
      _endTime = TimeOfDay.fromDateTime(appt.endDateTime);
      _selectedType = appt.type;
      _selectedStatus = appt.status;
    } else {
      // Initialize for new appointment
      _clientNameController = TextEditingController();
      _notesController = TextEditingController();
      _locationController = TextEditingController();
      // Default times (e.g., next hour slot)
      final now = DateTime.now();
      final initialStartTime = TimeOfDay(hour: now.hour + 1, minute: 0);
      _startTime = initialStartTime;
      _endTime = TimeOfDay(
          hour: initialStartTime.hour + 1,
          minute: initialStartTime.minute); // Default 1 hour duration
    }
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _notesController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  // --- Date & Time Pickers ---
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context, bool isStartTime) async {
    final TimeOfDay initialTime = isStartTime ? _startTime : _endTime;
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );
    if (picked != null) {
      setState(() {
        if (isStartTime) {
          _startTime = picked;
          // Optional: Auto-adjust end time if start time moves past it
          final startDateTime = DateTime(
              _selectedDate.year,
              _selectedDate.month,
              _selectedDate.day,
              _startTime.hour,
              _startTime.minute);
          final endDateTime = DateTime(_selectedDate.year, _selectedDate.month,
              _selectedDate.day, _endTime.hour, _endTime.minute);
          if (startDateTime.isAfter(endDateTime) ||
              startDateTime.isAtSameMomentAs(endDateTime)) {
            _endTime = TimeOfDay(
                hour: _startTime.hour + 1,
                minute: _startTime.minute); // Set end 1 hour after start
          }
        } else {
          _endTime = picked;
          // Optional: Validate that end time is after start time
          final startDateTime = DateTime(
              _selectedDate.year,
              _selectedDate.month,
              _selectedDate.day,
              _startTime.hour,
              _startTime.minute);
          final endDateTime = DateTime(_selectedDate.year, _selectedDate.month,
              _selectedDate.day, _endTime.hour, _endTime.minute);
          if (endDateTime.isBefore(startDateTime) ||
              endDateTime.isAtSameMomentAs(startDateTime)) {
            // Show error or reset end time
            _endTime = TimeOfDay(
                hour: _startTime.hour + 1, minute: _startTime.minute); // Reset
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text("End time must be after start time."),
              backgroundColor: AppColors.warning,
            ));
          }
        }
      });
    }
  }

  // --- Save Logic ---
  Future<void> _saveAppointment() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);

      final startDateTime = DateTime(_selectedDate.year, _selectedDate.month,
          _selectedDate.day, _startTime.hour, _startTime.minute);
      final endDateTime = DateTime(_selectedDate.year, _selectedDate.month,
          _selectedDate.day, _endTime.hour, _endTime.minute);

      // Validate end time is after start time (redundant due to _selectTime check, but good practice)
      if (endDateTime.isBefore(startDateTime) ||
          endDateTime.isAtSameMomentAs(startDateTime)) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("End time must be after start time."),
          backgroundColor: AppColors.error,
        ));
        setState(() => _isLoading = false);
        return;
      }

      try {
        if (_isEditing) {
          // Update existing appointment
          final updatedAppointment = widget.initialAppointment!.copyWith(
            clientName: _clientNameController.text.trim(),
            startDateTime: startDateTime,
            endDateTime: endDateTime,
            type: _selectedType,
            status: _selectedStatus,
            notes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
            location: _locationController.text.trim().isEmpty
                ? null
                : _locationController.text.trim(),
          );
          await _repository.updateAppointment(
              widget.lawyerUid, updatedAppointment);
          Get.back(result: updatedAppointment); // Return updated appointment
        } else {
          // Add new appointment
          final newAppointment = AppointmentModel(
            id: '', // Firestore generates ID
            clientId: '', // TODO: Implement client selection if needed
            clientName: _clientNameController.text.trim(),
            startDateTime: startDateTime,
            endDateTime: endDateTime,
            type: _selectedType,
            status: _selectedStatus,
            lawyerUid: widget.lawyerUid,
            notes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
            location: _locationController.text.trim().isEmpty
                ? null
                : _locationController.text.trim(),
          );
          await _repository.addAppointment(widget.lawyerUid, newAppointment);
          Get.back(result: newAppointment); // Return newly added appointment
        }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to save appointment: ${e.toString()}',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(10),
        );
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  // --- Build Method ---
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final String formattedDate =
        DateFormat('EEE, MMM d, yyyy').format(_selectedDate);
    final String formattedStartTime = _startTime.format(context);
    final String formattedEndTime = _endTime.format(context);

    return AlertDialog(
      title: Text(_isEditing ? 'Edit Appointment' : 'New Appointment'),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8, // Control dialog width
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min, // Take minimum height
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Client/Event Name
                TextFormField(
                  controller: _clientNameController,
                  decoration: _inputDecoration(
                      'Client / Event Name*', 'e.g., John Doe Consultation'),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Name cannot be empty'
                      : null,
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),

                // Date Picker
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: theme.dividerColor)),
                  leading: const Icon(Icons.calendar_month_outlined),
                  title: Text('Date: $formattedDate'),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: () => _selectDate(context),
                ),

                const SizedBox(height: 16),

                // Time Pickers (Start and End)
                Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: theme.dividerColor)),
                        leading:
                            const Icon(Icons.access_time_outlined, size: 20),
                        title: Text('Start: $formattedStartTime',
                            style: TextStyle(fontSize: 14)),
                        trailing: const Icon(Icons.edit_outlined, size: 16),
                        onTap: () =>
                            _selectTime(context, true), // isStartTime = true
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: theme.dividerColor)),
                        leading: const Icon(Icons.timer_off_outlined, size: 20),
                        title: Text('End: $formattedEndTime',
                            style: TextStyle(fontSize: 14)),
                        trailing: const Icon(Icons.edit_outlined, size: 16),
                        onTap: () =>
                            _selectTime(context, false), // isStartTime = false
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Appointment Type Dropdown
                DropdownButtonFormField<AppointmentType>(
                  value: _selectedType,
                  items: AppointmentType.values.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      // Capitalize first letter for display
                      child: Text(
                          type.name[0].toUpperCase() + type.name.substring(1)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedType = value);
                    }
                  },
                  decoration: _inputDecoration('Appointment Type*', ''),
                  validator: (value) => value == null ? 'Select a type' : null,
                ),
                const SizedBox(height: 16),

                // Appointment Status Dropdown
                DropdownButtonFormField<AppointmentStatus>(
                  value: _selectedStatus,
                  items: AppointmentStatus.values.map((status) {
                    return DropdownMenuItem(
                      value: status,
                      child: Text(status.name[0].toUpperCase() +
                          status.name.substring(1)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedStatus = value);
                    }
                  },
                  decoration: _inputDecoration('Appointment Status*', ''),
                  validator: (value) =>
                      value == null ? 'Select a status' : null,
                ),
                const SizedBox(height: 16),

                // Location (Optional)
                TextFormField(
                  controller: _locationController,
                  decoration: _inputDecoration('Location (Optional)',
                      'e.g., Office, Court Room 5, Zoom Link'),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),

                // Notes (Optional)
                TextFormField(
                  controller: _notesController,
                  decoration: _inputDecoration(
                      'Notes (Optional)', 'Add any relevant details...'),
                  maxLines: 3,
                  minLines: 1,
                  textCapitalization: TextCapitalization.sentences,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Get.back(), // Disable if loading
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _saveAppointment, // Disable if loading
          child: _isLoading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: Colors.white))
              : Text(_isEditing ? 'Update' : 'Save'),
        ),
      ],
    );
  }

  // Helper for Input Decoration
  InputDecoration _inputDecoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      isDense: true, // Make fields more compact in dialog
    );
  }
}
