class Transaction {
  final String id;
  final String supplierId;
  final String clientId;
  final double amount;
  final String description;
  final DateTime createdAt;
  final DateTime? paymentDueDate;
  TransactionStatus status;

  Transaction({
    required this.id,
    required this.supplierId,
    required this.clientId,
    required this.amount,
    required this.description,
    required this.createdAt,
    this.paymentDueDate,
    required this.status,
  });
}

enum TransactionStatus {
  pending,
  delivered,
  completed,
  disputed,
}