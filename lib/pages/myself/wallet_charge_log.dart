import 'package:app_client/constants/dimens.dart';
import 'package:flutter/material.dart';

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
        title: Text('充值记录'),
      ),
      body: ListView.builder(
          itemCount: 10,
          padding: EdgeInsets.all(Dimens.gap_dp15),
          itemBuilder: (BuildContext context, int index) {
            return buildLogRow(context);
          }),
    );
  }

  Widget buildLogRow(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('日期'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('支付宝充值'),
            Text('￥100'),
            Text('成功'),
          ],
        ),
        SizedBox(
          height: Dimens.gap_dp10,
        ),
      ],
    );
  }
}
