class TransactionModel {
  int transactionId;
  double amount;
  TransactionStatus transactionStatus;
  String? description;
  DateTime? transactionTime;

  TransactionModel({
    required this.amount,
    required this.transactionId,
    required this.transactionStatus,
    this.description,
    this.transactionTime,
  });
}

enum TransactionStatus { completed, pending }
