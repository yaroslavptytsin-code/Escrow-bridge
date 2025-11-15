import '../models/transaction_model.dart';
import '../models/user_model.dart';

class MockEscrowRepository {
  final List<Transaction> _transactions = [];
  final List<User> _users = [
    User(id: '1', name: 'Supplier A', email: 'supplier@a.com', type: UserType.supplier),
    User(id: '2', name: 'Client B', email: 'client@b.com', type: UserType.client),
  ];
  User? _currentUser;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    try {
      final user = _users.firstWhere((user) => user.email == email);
      _currentUser = user;
      return true;
    } catch (e) {
      return false;
    }
  }

  User? get currentUser => _currentUser;

  Future<Transaction> createTransaction(
    String clientId,
    String supplierId,
    double amount,
    String description,
    int paymentTermDays,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final newTransaction = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      supplierId: supplierId,
      clientId: clientId,
      amount: amount,
      description: description,
      createdAt: DateTime.now(),
      paymentDueDate: DateTime.now().add(Duration(days: paymentTermDays)),
      status: TransactionStatus.pending,
    );
    
    _transactions.add(newTransaction);
    return newTransaction;
  }

  Future<void> markAsDelivered(String transactionId) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final transactionIndex = _transactions.indexWhere((t) => t.id == transactionId);
    if (transactionIndex != -1) {
      _transactions[transactionIndex].status = TransactionStatus.delivered;
      print("INSTANT PAYMENT TRIGGERED: Paying supplier for transaction $transactionId");
    }
  }

  Future<List<Transaction>> getTransactionsForUser(String userId) async {
    await Future.delayed(const Duration(seconds: 1));
    
    return _transactions.where((t) => t.supplierId == userId || t.clientId == userId).toList();
  }
}