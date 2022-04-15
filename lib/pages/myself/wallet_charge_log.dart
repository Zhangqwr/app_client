import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

/// 充值记录页面
class WalletChargeLogPage extends StatefulWidget {
  const WalletChargeLogPage({Key? key}) : super(key: key);

  @override
  _WalletChargePageState createState() => _WalletChargePageState();
}

class _WalletChargePageState extends State<WalletChargeLogPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text('充值记录'),
      ),
      body: ListView.builder(
          itemCount: 10,
          padding: const EdgeInsets.all(Dimens.gap15),
          itemBuilder: (BuildContext context, int index) {
            return buildLogRow(context);
          }),
    );
  }

  Widget buildLogRow(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('日期'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('支付宝充值'),
            Text(100.toStringAsFixed(2).insertSymbolAtStart()),
            const Text('成功'),
          ],
        ),
        const SizedBox(
          height: Dimens.gap10,
        ),
      ],
    );
  }
}
