enum TransactionType { topUp, purchase, refund, cashback, send, receive }

class WalletTransaction {
  const WalletTransaction({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.amount,
    required this.date,
    this.status = 'Berhasil',
  });

  final String id;
  final TransactionType type;
  final String title;
  final String description;
  final double amount;
  final DateTime date;
  final String status;

  bool get isMoneyIn =>
      type == TransactionType.topUp ||
      type == TransactionType.refund ||
      type == TransactionType.cashback ||
      type == TransactionType.receive;
}
