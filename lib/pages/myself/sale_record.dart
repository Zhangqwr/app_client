import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/list/sell_order_list.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';

class SaleRecord extends StatelessWidget {
  const SaleRecord({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("出售记录"),
        elevation: 0.0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: IconFont(
              IconNames.icon_robot,
              size: 20,
            ),
            onPressed: () {
              NavigatorUtils.push(
                  context, TransactionQuotationAssistantPageRoute());
            },
          ),
        ],
      ),
      body: SellOrderList(
        enableSearchBar: false,
      ),
    );
  }
}
