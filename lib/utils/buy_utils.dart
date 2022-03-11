// 购买相关的工具方法

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

import 'flutter_log.dart';

/*
打开购买物品支付页面
context 上下文
amount 价格字符串
OnPay 点击支付按钮的回调
 */
void openPayView(
    {required BuildContext context,
    required String amount,
    required void Function(String payType) OnPay}) {
  showMaterialModalBottomSheet(
    context: context,
    elevation: 400,
    expand: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(6.0)),
    ),
    builder: (context) => SizedBox(
      height: defaultPaySelectionHeight,
      child: PaySelection(
        amount: amount,
        OnPay: OnPay,
      ),
    ),
  );
}

/*
购买商品
strPayType 支付类型
market_id 物品id
 */
Future<PackStr?> buyMarket(String strPayType, int marketId) async {
  final api = getOpenapi().getMarketApi();
  int payType = 0;
  if (strPayType == "wechat") {
    payType = 1;
  }
  if (strPayType == "alipay") {
    payType = 2;
  }
  final MarketBuyIn marketBuyIn = MarketBuyIn(
    (b) => b
      ..payType = payType
      ..marketId = marketId,
  );
  try {
    Response<PackStr> resp = await api.buy(marketBuyIn: marketBuyIn);
    return resp.data;
  } catch (e) {
    toastInfo('购买失败：500, 请联系开发者工作人员');
  }

  return null;
}
