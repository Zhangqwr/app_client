import 'package:flutter/material.dart';

class transactionHistory extends StatefulWidget {
  transactionHistory({Key? key}) : super(key: key);

  @override
  _transactionHistoryState createState() => _transactionHistoryState();
}

class _transactionHistoryState extends State<transactionHistory> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('成交历史'),
    );
  }
}
