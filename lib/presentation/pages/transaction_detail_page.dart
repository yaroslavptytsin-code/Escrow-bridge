import 'package:flutter/material.dart';
import '../../data/models/transaction_model.dart';

class TransactionDetailPage extends StatelessWidget {
  final Transaction transaction;
  const TransactionDetailPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final statusMeta = _statusMeta(transaction.status);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: statusMeta.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(statusMeta.icon, color: statusMeta.color),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '\${transaction.amount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      statusMeta.text,
                      style: TextStyle(
                        color: statusMeta.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 24),
            _infoRow('Description', transaction.description),
            _infoRow('Supplier ID', transaction.supplierId),
            _infoRow('Client ID', transaction.clientId),
            _infoRow('Created', transaction.createdAt.toLocal().toString()),
            if (transaction.paymentDueDate != null)
              _infoRow('Payment Due', transaction.paymentDueDate!.toLocal().toString()),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _StatusMeta {
  final String text;
  final Color color;
  final IconData icon;
  const _StatusMeta(this.text, this.color, this.icon);
}

_StatusMeta _statusMeta(TransactionStatus status) {
  switch (status) {
    case TransactionStatus.pending:
      return const _StatusMeta('Pending', Colors.orange, Icons.timelapse);
    case TransactionStatus.delivered:
      return const _StatusMeta('Delivered', Colors.blue, Icons.local_shipping);
    case TransactionStatus.completed:
      return const _StatusMeta('Completed', Colors.green, Icons.check_circle);
    case TransactionStatus.disputed:
      return const _StatusMeta('Disputed', Colors.red, Icons.report);
  }
}

IconData _getStatusIcon(TransactionStatus status) {
  switch (status) {
    case TransactionStatus.pending:
      return Icons.timelapse;
    case TransactionStatus.delivered:
      return Icons.local_shipping;
    case TransactionStatus.completed:
      return Icons.check_circle;
    case TransactionStatus.disputed:
      return Icons.report;
  }
}

Widget _buildTransactionCard(Transaction transaction, BuildContext context) {
  final meta = _statusMeta(transaction.status);

  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: meta.color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          meta.icon,
          color: meta.color,
        ),
      ),
      title: Text(
        '\${transaction.amount.toStringAsFixed(2)}',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(transaction.description),
          const SizedBox(height: 4),
          Text(
            meta.text,
            style: TextStyle(color: meta.color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TransactionDetailPage(
              transaction: transaction,
            ),
          ),
        );
      },
    ),
  );
}