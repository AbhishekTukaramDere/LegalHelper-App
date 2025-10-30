// File: lib/features/billing/controllers/billing_controller.dart
import 'dart:async'; // For StreamSubscription
import 'package:flutter/material.dart'; // For confirmation dialog
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // For date formatting in helper extension
import 'package:legal_helper/core/constants/app_colors.dart'; // For snackbar colors
import 'package:legal_helper/data/models/client_model.dart';
import 'package:legal_helper/data/models/invoice_model.dart';
import 'package:legal_helper/data/models/payment_model.dart'; // Import PaymentModel
import 'package:legal_helper/data/repositories/auth_repository.dart';
import 'package:legal_helper/data/repositories/billing_repository.dart';
import 'package:legal_helper/routes/app_routes.dart';

// Helper extension for date formatting (consistent across the feature)
extension DateTimeFormatting on DateTime {
  String formatDMY() => DateFormat('dd MMM yyyy').format(this);
  String formatLong() => DateFormat('EEEE, MMMM d, yyyy').format(this);
}

class BillingController extends GetxController {
  // --- Repositories ---
  final BillingRepository _billingRepository = BillingRepository();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  // --- UI State Observables ---
  final isLoadingClients = true.obs; // Tracks loading state for the client list
  final isLoadingDetails =
      false.obs; // Tracks loading state for detail screens or actions
  final RxString currentLawyerUid = ''.obs;

  // --- Data Observables ---
  final RxList<ClientModel> clients = <ClientModel>[].obs;
  final RxList<InvoiceModel> invoices = <InvoiceModel>[].obs;
  // Map client ID to their current pending balance
  final RxMap<String, double> clientBalances = <String, double>{}.obs;
  // Overall totals
  final RxDouble totalBilled = 0.0.obs;
  final RxDouble totalReceived = 0.0.obs;
  final RxDouble totalPending = 0.0.obs;

  // --- Currency Formatter ---
  final currencyFormat =
      NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

  // --- Detail View / Add Screen State ---
  final Rxn<ClientModel> selectedClient = Rxn<ClientModel>();
  final Rxn<InvoiceModel> selectedInvoice = Rxn<InvoiceModel>();
  final RxList<PaymentModel> currentInvoicePayments = <PaymentModel>[].obs;

  // --- Add/Edit Form Controllers ---
  // Add Client
  final clientNameController = TextEditingController();
  final clientEmailController = TextEditingController();
  final clientPhoneController = TextEditingController();
  final clientAddressController = TextEditingController();
  // Add Invoice
  final invoicePurposeController = TextEditingController();
  final invoiceAmountController = TextEditingController();
  final invoiceNotesController = TextEditingController();
  final Rxn<DateTime> invoiceDueDate = Rxn<DateTime>();
  // Stores client selected in dropdown OR pre-filled from context
  final Rxn<ClientModel> invoiceSelectedClient = Rxn<ClientModel>();
  // Add Payment
  final paymentAmountController = TextEditingController();
  final paymentMethodController = TextEditingController();
  final paymentNotesController = TextEditingController();
  final Rx<DateTime> paymentDate = DateTime.now().obs;

  // --- Stream Subscriptions ---
  StreamSubscription? _clientsSubscription;
  StreamSubscription? _invoicesSubscription;
  StreamSubscription? _paymentsSubscription; // For invoice detail screen

  // --- Lifecycle Methods ---
  @override
  void onInit() {
    super.onInit();
    _fetchLawyerUidAndListen();
  }

  @override
  void onClose() {
    // Dispose text controllers
    clientNameController.dispose();
    clientEmailController.dispose();
    clientPhoneController.dispose();
    clientAddressController.dispose();
    invoicePurposeController.dispose();
    invoiceAmountController.dispose();
    invoiceNotesController.dispose();
    paymentAmountController.dispose();
    paymentMethodController.dispose();
    paymentNotesController.dispose();

    // Cancel stream subscriptions
    _cancelSubscriptions();
    super.onClose();
  }

  // --- Initialization ---
  void _fetchLawyerUidAndListen() {
    final user = _authRepository.currentFirebaseUser;
    if (user != null) {
      currentLawyerUid.value = user.uid;
      _listenToData(); // Start listening once UID is available
    } else {
      // Handle case where user is not logged in (e.g., redirect to login)
      isLoadingClients.value = false; // Stop loading indicator
      Get.snackbar('Error', 'User not logged in.',
          snackPosition: SnackPosition.BOTTOM);
      // Optional: Get.offAllNamed(Routes.LOGIN);
    }
  }

  // --- Data Listening ---
  void _listenToData() {
    if (currentLawyerUid.isEmpty) return; // Guard against empty UID

    isLoadingClients.value = true;
    _cancelSubscriptions(); // Cancel existing listeners before starting new ones

    // Listen to Clients
    _clientsSubscription = _billingRepository
        .getClientsStream(currentLawyerUid.value)
        .listen((clientList) {
      clients.assignAll(clientList);
      isLoadingClients.value = false; // Update loading state
      _calculateClientBalances(); // Recalculate balances when clients change
    }, onError: _handleStreamError("Clients"));

    // Listen to ALL Invoices for overall calculations
    _invoicesSubscription = _billingRepository
        .getInvoicesStream(currentLawyerUid.value)
        .listen((invoiceList) {
      invoices.assignAll(invoiceList);
      _calculateOverallTotals(); // Recalculate totals
      _calculateClientBalances(); // Recalculate balances based on ALL invoices
    }, onError: _handleStreamError("Invoices"));
  }

  // Helper to cancel all active subscriptions
  void _cancelSubscriptions() {
    _clientsSubscription?.cancel();
    _invoicesSubscription?.cancel();
    _paymentsSubscription?.cancel();
  }

  // Helper for consistent stream error handling
  Function(dynamic) _handleStreamError(String dataType) {
    return (error) {
      print("Error listening to $dataType: $error");
      if (dataType == "Clients") isLoadingClients.value = false;
      if (dataType == "Payments") isLoadingDetails.value = false;
      Get.snackbar('Error', 'Could not load $dataType data.',
          snackPosition: SnackPosition.BOTTOM);
    };
  }

  // --- Calculations ---
  void _calculateOverallTotals() {
    double billed = 0.0;
    double received = 0.0;
    double pending = 0.0;

    for (var invoice in invoices) {
      if (invoice.status != InvoiceStatus.cancelled) {
        billed += invoice.totalAmount;
        received += invoice.amountPaid;
        // Pending is the remaining due amount for non-paid/non-cancelled invoices
        if (invoice.status == InvoiceStatus.pending ||
            invoice.status == InvoiceStatus.partiallyPaid) {
          pending += invoice.amountDue;
        }
      }
    }
    totalBilled.value = billed;
    totalReceived.value = received;
    totalPending.value = pending;
  }

  // Calculate pending balance for each client based on ALL invoices
  void _calculateClientBalances() {
    final balances = <String, double>{};
    for (var invoice in invoices) {
      if (invoice.status == InvoiceStatus.pending ||
          invoice.status == InvoiceStatus.partiallyPaid) {
        balances.update(
          invoice.clientId,
          (value) => value + invoice.amountDue,
          ifAbsent: () => invoice.amountDue,
        );
      } else {
        // Ensure clients with 0 balance are still in the map if they exist
        if (!balances.containsKey(invoice.clientId)) {
          balances[invoice.clientId] = 0.0;
        }
      }
    }
    clientBalances.assignAll(balances);
  }

  // --- Navigation Methods (Used by BillingScreen) ---

  // Navigate to Add Client Screen
  void goToAddClient() {
    _clearClientForm(); // Clear form before navigating
    Get.toNamed(Routes.BILLING_ADD_CLIENT);
  }

  // Navigate to Add Invoice Screen
  // Optionally accepts a ClientModel to pre-fill the client field
  void goToAddInvoice({ClientModel? client}) {
    _clearInvoiceForm(); // Clear form
    invoiceSelectedClient.value =
        client; // Set pre-selected client (can be null)
    Get.toNamed(Routes.BILLING_ADD_INVOICE);
  }

  // Navigate to Client Detail Screen
  void viewClientDetails(ClientModel client) {
    selectedClient.value = client;
    selectedInvoice.value = null; // Clear selected invoice when viewing client
    _listenToPaymentsForInvoice(null); // Stop listening to payments
    Get.toNamed(Routes.BILLING_CLIENT_DETAIL);
  }

  // --- CRUD Operations ---

  // Add Client
  Future<void> addClient() async {
    // Basic validation (can be enhanced with Form key)
    if (clientNameController.text.trim().isEmpty) {
      _showErrorSnackbar('Client name cannot be empty.');
      return;
    }
    if (clientEmailController.text.trim().isNotEmpty &&
        !GetUtils.isEmail(clientEmailController.text.trim())) {
      _showErrorSnackbar('Please enter a valid email address.');
      return;
    }

    isLoadingDetails.value = true;
    try {
      final newClient = ClientModel(
        id: '', // Firestore generates ID
        name: clientNameController.text.trim(),
        email: clientEmailController.text.trim().isEmpty
            ? null
            : clientEmailController.text.trim(),
        phone: clientPhoneController.text.trim().isEmpty
            ? null
            : clientPhoneController.text.trim(),
        address: clientAddressController.text.trim().isEmpty
            ? null
            : clientAddressController.text.trim(),
        createdAt: DateTime.now(),
      );
      await _billingRepository.addClient(currentLawyerUid.value, newClient);
      Get.back(); // Go back after successful add
      _showSuccessSnackbar('Client added successfully!');
    } catch (e) {
      _showErrorSnackbar('Failed to add client: ${e.toString()}');
    } finally {
      isLoadingDetails.value = false;
    }
  }

  // Add Invoice
  Future<void> addInvoice() async {
    // Validation
    final selectedClient = invoiceSelectedClient.value;
    final purpose = invoicePurposeController.text.trim();
    final amountText = invoiceAmountController.text.trim();
    final amount = double.tryParse(amountText);

    if (selectedClient == null) {
      _showErrorSnackbar('Please select a client.');
      return;
    }
    if (purpose.isEmpty) {
      _showErrorSnackbar('Invoice purpose cannot be empty.');
      return;
    }
    if (amount == null || amount <= 0) {
      _showErrorSnackbar('Please enter a valid positive amount.');
      return;
    }

    isLoadingDetails.value = true;
    try {
      final newInvoice = InvoiceModel(
        id: '', // Firestore generates ID
        clientId: selectedClient.id,
        clientName: selectedClient.name, // Denormalize name
        purpose: purpose,
        totalAmount: amount,
        issueDate: DateTime.now(), // Issue date is now
        dueDate: invoiceDueDate.value, // Can be null
        notes: invoiceNotesController.text.trim().isEmpty
            ? null
            : invoiceNotesController.text.trim(),
        status: InvoiceStatus.pending, // Initial status
      );
      await _billingRepository.addInvoice(currentLawyerUid.value, newInvoice);
      Get.back(); // Go back from add screen
      _showSuccessSnackbar('Invoice added successfully!');
    } catch (e) {
      _showErrorSnackbar('Failed to add invoice: ${e.toString()}');
    } finally {
      isLoadingDetails.value = false;
    }
  }

  // Delete Invoice (with confirmation)
  void deleteInvoiceWithConfirmation(InvoiceModel invoice) {
    Get.defaultDialog(
      title: 'Delete Invoice?',
      middleText:
          'Are you sure you want to delete invoice for "${invoice.purpose}"? This action cannot be undone and will also delete associated payments.',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: AppColors.error, // Use error color for delete button
      onConfirm: () async {
        Get.back(); // Close dialog first
        isLoadingDetails.value = true; // Show loading on relevant screen
        try {
          await _billingRepository.deleteInvoice(
              currentLawyerUid.value, invoice.id);
          _showSuccessSnackbar('Invoice deleted successfully.');
          // If deleting from detail screen, navigate back
          if (Get.currentRoute == Routes.BILLING_INVOICE_DETAIL) {
            Get.back();
          }
        } catch (e) {
          _showErrorSnackbar('Failed to delete invoice: ${e.toString()}');
        } finally {
          isLoadingDetails.value = false;
        }
      },
      onCancel: () {}, // No action on cancel
    );
  }

  // --- Detail Screen Logic ---

  // Computed property to get invoices for the selected client
  List<InvoiceModel> get currentClientInvoices {
    if (selectedClient.value == null) return [];
    return invoices
        .where((inv) => inv.clientId == selectedClient.value!.id)
        .toList();
  }

  // REMOVED duplicate getter
  // List<PaymentModel> get currentInvoicePayments {
  //   // This relies on the _paymentsSubscription being active
  //   return currentInvoicePayments; //<- This was causing the error
  // }

  // Navigate to Invoice Detail Screen
  void viewInvoiceDetails(InvoiceModel invoice) {
    selectedInvoice.value = invoice;
    // Set selected client as well, if needed on the invoice detail screen
    selectedClient.value =
        clients.firstWhereOrNull((c) => c.id == invoice.clientId);
    _listenToPaymentsForInvoice(invoice.id); // Start listening to payments
    Get.toNamed(Routes.BILLING_INVOICE_DETAIL);
  }

  // Start/Stop listening to payments for a specific invoice
  void _listenToPaymentsForInvoice(String? invoiceId) {
    _paymentsSubscription?.cancel(); // Cancel previous listener
    currentInvoicePayments.clear(); // Clear old payments

    if (invoiceId != null && currentLawyerUid.isNotEmpty) {
      isLoadingDetails.value = true; // Indicate loading payments
      _paymentsSubscription = _billingRepository
          .getPaymentsStream(currentLawyerUid.value, invoiceId)
          .listen((paymentList) {
        currentInvoicePayments.assignAll(paymentList);
        isLoadingDetails.value = false;
      }, onError: (error) {
        _handleStreamError("Payments")(error); // Use central error handler
        isLoadingDetails.value = false;
      });
    } else {
      isLoadingDetails.value = false; // Not loading if no invoiceId
    }
  }

  // Navigate to Add Payment Screen
  void goToAddPayment(InvoiceModel invoice) {
    selectedInvoice.value = invoice; // Set context
    _clearPaymentForm(); // Clear previous data
    // Pre-fill amount with remaining due?
    if (invoice.amountDue > 0) {
      paymentAmountController.text = invoice.amountDue.toStringAsFixed(2);
    }
    paymentDate.value = DateTime.now(); // Reset date to today
    Get.toNamed(Routes.BILLING_ADD_PAYMENT);
  }

  // Add Payment
  Future<void> addPayment() async {
    final invoice = selectedInvoice.value;
    final amountText = paymentAmountController.text.trim();
    final amount = double.tryParse(amountText);

    if (invoice == null) {
      _showErrorSnackbar('Invoice context is missing.');
      return;
    }
    if (amount == null || amount <= 0) {
      _showErrorSnackbar('Please enter a valid positive payment amount.');
      return;
    }
    // Optional: Warn if payment exceeds due amount, but allow overpayment
    if (amount > invoice.amountDue + 0.01) {
      // Allow for tiny float errors
      // Consider showing a confirmation dialog for overpayment
      bool confirmOverpayment = await Get.defaultDialog<bool>(
            title: 'Confirm Overpayment',
            middleText:
                'The payment amount (${currencyFormat.format(amount)}) exceeds the amount due (${currencyFormat.format(invoice.amountDue)}).\nDo you want to proceed?',
            textConfirm: 'Proceed',
            textCancel: 'Cancel',
            confirmTextColor: Colors.white,
          ) ??
          false; // Default to false if dialog is dismissed
      if (!confirmOverpayment) {
        return; // Stop if user cancels overpayment
      }
    }

    isLoadingDetails.value = true;
    try {
      final newPayment = PaymentModel(
        id: '', // Firestore generates ID
        invoiceId: invoice.id,
        clientId: invoice.clientId, // Include clientId for potential queries
        amount: amount,
        paymentDate: paymentDate.value,
        method: paymentMethodController.text.trim().isEmpty
            ? null
            : paymentMethodController.text.trim(),
        notes: paymentNotesController.text.trim().isEmpty
            ? null
            : paymentNotesController.text.trim(),
      );

      await _billingRepository.addPayment(currentLawyerUid.value, newPayment);
      // Fetch the updated invoice to refresh the detail screen display
      // Note: The stream listener for invoices will eventually update totals,
      // but fetching directly ensures the detail screen reflects the change immediately.
      selectedInvoice.value = await _billingRepository.getInvoice(
          currentLawyerUid.value, invoice.id);

      Get.back(); // Go back from add payment screen
      _showSuccessSnackbar('Payment recorded successfully!');
    } catch (e) {
      _showErrorSnackbar('Failed to record payment: ${e.toString()}');
    } finally {
      isLoadingDetails.value = false;
    }
  }

  // Delete Payment (with confirmation)
  void deletePaymentWithConfirmation(PaymentModel payment) {
    Get.defaultDialog(
      title: 'Delete Payment?',
      middleText:
          'Are you sure you want to delete this payment of ${currencyFormat.format(payment.amount)} recorded on ${payment.paymentDate.formatDMY()}?',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: AppColors.error,
      onConfirm: () async {
        Get.back(); // Close dialog
        isLoadingDetails.value = true;
        try {
          await _billingRepository.deletePayment(
              currentLawyerUid.value, payment);
          // Refresh the selected invoice data after deletion
          if (selectedInvoice.value != null) {
            selectedInvoice.value = await _billingRepository.getInvoice(
                currentLawyerUid.value, selectedInvoice.value!.id);
          }
          _showSuccessSnackbar('Payment deleted successfully.');
          // The payment list will update automatically via the stream listener
        } catch (e) {
          _showErrorSnackbar('Failed to delete payment: ${e.toString()}');
        } finally {
          isLoadingDetails.value = false;
        }
      },
      onCancel: () {},
    );
  }

  // --- Form Clearing ---
  void _clearClientForm() {
    clientNameController.clear();
    clientEmailController.clear();
    clientPhoneController.clear();
    clientAddressController.clear();
  }

  void _clearInvoiceForm() {
    invoiceSelectedClient.value = null; // Clear selected client too
    invoicePurposeController.clear();
    invoiceAmountController.clear();
    invoiceNotesController.clear();
    invoiceDueDate.value = null; // Reset due date
  }

  void _clearPaymentForm() {
    paymentAmountController.clear();
    paymentMethodController.clear();
    paymentNotesController.clear();
    paymentDate.value = DateTime.now(); // Reset date
  }

  // --- Snackbar Helpers ---
  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: AppColors.textWhite,
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
    );
  }

  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success,
      colorText: AppColors.textWhite,
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
    );
  }
}

// Define the missing routes in app_routes.dart if they don't exist:
// static const BILLING_ADD_CLIENT = '/billing/add-client';
// static const BILLING_ADD_INVOICE = '/billing/add-invoice';
// static const BILLING_CLIENT_DETAIL = '/billing/client-detail';
// static const BILLING_INVOICE_DETAIL = '/billing/invoice-detail';
// static const BILLING_ADD_PAYMENT = '/billing/add-payment';

// Make sure to add GetPage entries for these routes in app_pages.dart,
// binding the BillingController appropriately.
