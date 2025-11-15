import 'package:flutter/foundation.dart';
import '../../data/models/transaction_model.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/mock_escrow_repository.dart';

class EscrowProvider with ChangeNotifier {
  final MockEscrowRepository _repository = MockEscrowRepository();

  User? get currentUser => _repository.currentUser;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Transaction> _transactions = [];
  List<Transaction> get transactions => _transactions;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    final success = await _repository.login(email, password);
    
    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<void> createTransaction(
    String supplierId,
    double amount,
    String description,
    int paymentTermDays,
  ) async {
    if (currentUser == null) return;
    
    _isLoading = true;
    notifyListeners();
    
    await _repository.createTransaction(
      currentUser!.id,
      supplierId,
      amount,
      description,
      paymentTermDays,
    );
    
    await _loadTransactions();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> markAsDelivered(String transactionId) async {
    _isLoading = true;
    notifyListeners();
    
    await _repository.markAsDelivered(transactionId);
    await _loadTransactions();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> getTransactionsForUser() async {
    if (currentUser == null) return;
    
    _isLoading = true;
    notifyListeners();
    
    _transactions = await _repository.getTransactionsForUser(currentUser!.id);
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadTransactions() async {
    if (currentUser == null) return;
    
    _transactions = await _repository.getTransactionsForUser(currentUser!.id);
    notifyListeners();
  }
}