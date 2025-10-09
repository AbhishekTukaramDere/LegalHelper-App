import 'package:get/get.dart';

class CalendarController extends GetxController {
  final selectedDate = DateTime.now().obs;
  final appointments = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadAppointments();
  }

  void loadAppointments() {
    appointments.value = [
      {
        'time': '10:00 AM',
        'client': 'Mr. John Doe',
        'type': 'Consultation',
        'status': 'confirmed',
      },
      {
        'time': '02:00 PM',
        'client': 'Ms. Jane Smith',
        'type': 'Court Hearing',
        'status': 'pending',
      },
      {
        'time': '04:30 PM',
        'client': 'Mr. Robert Brown',
        'type': 'Document Review',
        'status': 'confirmed',
      },
    ];
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
    loadAppointments();
  }
}
