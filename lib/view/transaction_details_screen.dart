import 'package:flutter/material.dart';
import 'package:quid_cash/transactions_models.dart';

class TransactionDetailsScreen extends StatelessWidget {
  const TransactionDetailsScreen({super.key, required this.transactionDetails});
  final TransactionModel transactionDetails;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transaction Details")),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            transactionContent(
                title: "Transaction Date : ",
                content: transactionDetails.transactionTime?.toString() ??
                    DateTime.now().toString()),
            transactionContent(
                title: "Transaction Id :",
                content: transactionDetails.transactionId.toString()),
            transactionContent(
                title: "Transaction Amount :",
                content: transactionDetails.amount.toString()),
            transactionContent(
                title: "Transaction Description :",
                content: transactionDetails.description?.toString() ??
                    " No Description"),
            transactionContent(
                title: "Transaction Status :",
                content: transactionDetails.transactionStatus.toString())
          ],
        ),
      ),
    );
  }
}

Row transactionContent({required String title, String? content}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
            overflow: TextOverflow.clip,
            fontSize: 16,
            fontWeight: FontWeight.bold),
      ),
      const SizedBox(width: 20),
      Expanded(
        child: Text(
          content.toString(),
          style: const TextStyle(overflow: TextOverflow.clip, fontSize: 16),
        ),
      ),
    ],
  );
}
