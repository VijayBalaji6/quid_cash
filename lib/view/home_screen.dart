import 'package:flutter/material.dart';
import 'package:quid_cash/dummy_transactions.dart';
import 'package:quid_cash/transactions_models.dart';
import 'package:quid_cash/view/transaction_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TransactionStatus? selectedTranactionStatus;
  List<TransactionModel> dummyTransactionsData = dummyTransactions;

  void updateTransactionStatus(TransactionStatus? selectedTransactionStatus) {
    selectedTranactionStatus = selectedTransactionStatus;
    updateTransaction();
  }

  String returnStatus(TransactionStatus? transactionStatus) {
    switch (transactionStatus) {
      case TransactionStatus.completed:
        return "Completed";
      case TransactionStatus.pending:
        return "Pending";
      default:
        return "all";
    }
  }

  Row buildRadio(TransactionStatus? value) {
    return Row(
      children: [
        Radio<TransactionStatus?>(
            value: value,
            groupValue: selectedTranactionStatus,
            onChanged: (TransactionStatus? value) {
              updateTransactionStatus(value);
            }),
        const SizedBox(
          width: 10,
        ),
        Text(returnStatus(value)),
      ],
    );
  }

  updateTransaction() {
    if (selectedTranactionStatus == TransactionStatus.completed) {
      dummyTransactionsData = dummyTransactions
          .where((element) =>
              element.transactionStatus == TransactionStatus.completed)
          .toList();
    } else if (selectedTranactionStatus == TransactionStatus.pending) {
      dummyTransactionsData = dummyTransactions
          .where((element) =>
              element.transactionStatus == TransactionStatus.pending)
          .toList();
    } else {
      dummyTransactionsData = dummyTransactions;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Transactions"),
      ),
      body: Column(
        children: [
          Row(
            children: [
              buildRadio(null),
              buildRadio(TransactionStatus.completed),
              buildRadio(TransactionStatus.pending),
            ],
          ),
          Expanded(
            child: ListView.separated(
                shrinkWrap: true,
                itemCount: dummyTransactionsData.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (BuildContext context, int index) {
                  final TransactionModel currentTranaction =
                      dummyTransactionsData[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: ((BuildContext context) =>
                                  TransactionDetailsScreen(
                                      transactionDetails: currentTranaction))));
                    },
                    child: ListTile(
                      trailing: const Icon(Icons.arrow_forward_ios),
                      title: Text(
                          "Transaction Id : ${currentTranaction.transactionId}"),
                      subtitle: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Amount : ${currentTranaction.amount}"),
                          Text(
                              "Status : ${returnStatus(currentTranaction.transactionStatus)}")
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
