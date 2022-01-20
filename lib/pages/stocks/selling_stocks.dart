import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SellingStockPage extends StatelessWidget with AppbarBuilder {
  final bool enableNavigationBar;
  const SellingStockPage({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: enableNavigationBar ? buildAppbar(context, '在售管理') : null,
      body: ListView(
        children: [
          Text('正在售卖'),
        ],
      ),
    );
  }
}
