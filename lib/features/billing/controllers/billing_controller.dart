import 'package:get/get.dart';

class BillingController extends GetxController {
  final invoices = <Map<String, dynamic>>[].obs;
  final totalRevenue = 0.0.obs;
  final pendingAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadInvoices();
  }

  void loadInvoices() {
    invoices.value = [
      {
        'id': 'INV-001',
        'client': 'Mr. John Doe',
        'amount': 15000.0,
        'status': 'paid',
        'date': DateTime.now().subtract(const Duration(days: 5)),
      },
      {
        'id': 'INV-002',
        'client': 'Ms. Jane Smith',
        'amount': 25000.0,
        'status': 'pending',
        'date': DateTime.now().subtract(const Duration(days: 2)),
      },
      {
        'id': 'INV-003',
        'client': 'Mr. Robert Brown',
        'amount': 10000.0,
        'status': 'paid',
        'date': DateTime.now().subtract(const Duration(days: 10)),
      },
    ];

    _calculateTotals();
  }

  void _calculateTotals() {
    double total = 0;
    double pending = 0;

    for (var invoice in invoices) {
      total += invoice['amount'] as double;
      if (invoice['status'] == 'pending') {
        pending += invoice['amount'] as double;
      }
    }

    totalRevenue.value = total;
    pendingAmount.value = pending;
  }
}
