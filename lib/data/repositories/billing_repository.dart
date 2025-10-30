// File: lib/data/repositories/billing_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:legal_helper/data/models/client_model.dart';
import 'package:legal_helper/data/models/invoice_model.dart';
import 'package:legal_helper/data/models/payment_model.dart';

class BillingRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Base collection path helper
  CollectionReference _getBaseCollection(
      String lawyerUid, String subCollection) {
    // Assumes lawyer-specific data is stored under the user's document
    // Path: /users/{lawyerUid}/{subCollection}
    return _firestore
        .collection('users')
        .doc(lawyerUid)
        .collection(subCollection);
  }

  // --- Client Operations ---

  Future<void> addClient(String lawyerUid, ClientModel client) async {
    await _getBaseCollection(lawyerUid, 'clients').add(client.toJson());
  }

  Stream<List<ClientModel>> getClientsStream(String lawyerUid) {
    return _getBaseCollection(lawyerUid, 'clients')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ClientModel.fromSnapshot(doc)).toList());
  }

  Future<void> updateClient(String lawyerUid, ClientModel client) async {
    await _getBaseCollection(lawyerUid, 'clients')
        .doc(client.id)
        .update(client.toJson());
  }

  Future<void> deleteClient(String lawyerUid, String clientId) async {
    // Consider deleting related invoices and payments or handle orphaned data
    // For simplicity, just deleting the client here. Implement cascade delete if needed.
    await _getBaseCollection(lawyerUid, 'clients').doc(clientId).delete();
  }

  // --- Invoice Operations ---

  Future<DocumentReference> addInvoice(
      String lawyerUid, InvoiceModel invoice) async {
    return await _getBaseCollection(lawyerUid, 'invoices')
        .add(invoice.toJson());
  }

  // Get invoices, optionally filtered by client
  Stream<List<InvoiceModel>> getInvoicesStream(String lawyerUid,
      {String? clientId}) {
    Query query = _getBaseCollection(lawyerUid, 'invoices');
    if (clientId != null) {
      query = query.where('clientId', isEqualTo: clientId);
    }
    return query
        .orderBy('issueDate',
            descending: true) // Order by issue date, newest first
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => InvoiceModel.fromSnapshot(doc))
            .toList());
  }

  // Get a single invoice by ID
  Future<InvoiceModel> getInvoice(String lawyerUid, String invoiceId) async {
    DocumentSnapshot doc =
        await _getBaseCollection(lawyerUid, 'invoices').doc(invoiceId).get();
    if (!doc.exists) {
      throw Exception("Invoice not found");
    }
    return InvoiceModel.fromSnapshot(doc);
  }

  Future<void> updateInvoice(String lawyerUid, InvoiceModel invoice) async {
    await _getBaseCollection(lawyerUid, 'invoices')
        .doc(invoice.id)
        .update(invoice.toJson());
  }

  Future<void> deleteInvoice(String lawyerUid, String invoiceId) async {
    // Also delete related payments to avoid orphaned data
    await deletePaymentsForInvoice(lawyerUid, invoiceId);
    await _getBaseCollection(lawyerUid, 'invoices').doc(invoiceId).delete();
  }

  // --- Payment Operations ---

  Future<void> addPayment(String lawyerUid, PaymentModel payment) async {
    WriteBatch batch = _firestore.batch();

    // 1. Add the payment document
    DocumentReference paymentRef =
        _getBaseCollection(lawyerUid, 'payments').doc(); // Auto-generate ID
    batch.set(paymentRef, payment.toJson());

    // 2. Update the corresponding invoice's amountPaid
    DocumentReference invoiceRef =
        _getBaseCollection(lawyerUid, 'invoices').doc(payment.invoiceId);
    batch.update(invoiceRef, {
      'amountPaid': FieldValue.increment(payment.amount),
      // Status update will be handled separately after commit
    });

    // Commit the batch transaction
    await batch.commit();

    // 3. After successful commit, update the invoice status
    await _updateInvoiceStatusAfterPayment(lawyerUid, payment.invoiceId);
  }

  // Helper function to update invoice status based on amount paid vs total amount
  Future<void> _updateInvoiceStatusAfterPayment(
      String lawyerUid, String invoiceId) async {
    try {
      InvoiceModel invoice =
          await getInvoice(lawyerUid, invoiceId); // Fetch the updated invoice
      InvoiceStatus newStatus;

      // Determine the new status
      if (invoice.amountPaid >= invoice.totalAmount) {
        newStatus = InvoiceStatus.paid;
      } else if (invoice.amountPaid > 0) {
        newStatus = InvoiceStatus.partiallyPaid;
      } else {
        newStatus = InvoiceStatus
            .pending; // Should ideally not happen if adding payment, but good failsafe
      }

      // Update status only if it changed
      if (newStatus != invoice.status) {
        await _getBaseCollection(lawyerUid, 'invoices').doc(invoiceId).update(
            {'status': newStatus.name}); // Update with the new status name
      }
    } catch (e) {
      print("Error updating invoice status after payment for $invoiceId: $e");
      // Log error or handle as needed
    }
  }

  Stream<List<PaymentModel>> getPaymentsStream(
      String lawyerUid, String invoiceId) {
    return _getBaseCollection(lawyerUid, 'payments')
        .where('invoiceId', isEqualTo: invoiceId)
        .orderBy('paymentDate', descending: true) // Newest payments first
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PaymentModel.fromSnapshot(doc))
            .toList());
  }

  // Delete a specific payment and update the invoice
  Future<void> deletePayment(String lawyerUid, PaymentModel payment) async {
    WriteBatch batch = _firestore.batch();

    // 1. Delete the payment document
    DocumentReference paymentRef =
        _getBaseCollection(lawyerUid, 'payments').doc(payment.id);
    batch.delete(paymentRef);

    // 2. Decrement the amountPaid on the invoice
    DocumentReference invoiceRef =
        _getBaseCollection(lawyerUid, 'invoices').doc(payment.invoiceId);
    batch.update(invoiceRef, {
      'amountPaid':
          FieldValue.increment(-payment.amount), // Subtract the payment amount
    });

    await batch.commit();

    // 3. Re-calculate and update invoice status after commit
    await _updateInvoiceStatusAfterPayment(lawyerUid, payment.invoiceId);
  }

  // Helper to delete all payments associated with an invoice (used when deleting an invoice)
  Future<void> deletePaymentsForInvoice(
      String lawyerUid, String invoiceId) async {
    // Fetch all payments for the invoice
    QuerySnapshot paymentSnapshot =
        await _getBaseCollection(lawyerUid, 'payments')
            .where('invoiceId', isEqualTo: invoiceId)
            .get();

    // Use a batch to delete them efficiently
    WriteBatch batch = _firestore.batch();
    for (DocumentSnapshot doc in paymentSnapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // --- Calculation Helpers (Consider moving logic to Controller if complex) ---

  // Get total pending amount for a lawyer
  Stream<double> getTotalPendingAmountStream(String lawyerUid) {
    return getInvoicesStream(lawyerUid).map((invoices) {
      double totalPending = 0.0;
      for (var invoice in invoices) {
        // Include pending and partially paid invoices in the pending calculation
        if (invoice.status == InvoiceStatus.pending ||
            invoice.status == InvoiceStatus.partiallyPaid) {
          totalPending +=
              invoice.amountDue; // Use the calculated amountDue getter
        }
      }
      return totalPending;
    });
  }

  // Get total amount received (sum of amountPaid across all invoices)
  Stream<double> getTotalReceivedAmountStream(String lawyerUid) {
    return getInvoicesStream(lawyerUid).map((invoices) {
      double totalReceived = 0.0;
      for (var invoice in invoices) {
        totalReceived += invoice.amountPaid;
      }
      return totalReceived;
    });
  }

  // Get total amount billed (sum of totalAmount across all non-cancelled invoices)
  Stream<double> getTotalBilledAmountStream(String lawyerUid) {
    return getInvoicesStream(lawyerUid).map((invoices) {
      double totalBilled = 0.0;
      for (var invoice in invoices) {
        if (invoice.status != InvoiceStatus.cancelled) {
          // Exclude cancelled invoices
          totalBilled += invoice.totalAmount;
        }
      }
      return totalBilled;
    });
  }
}
