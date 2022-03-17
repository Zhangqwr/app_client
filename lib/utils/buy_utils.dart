// 购买相关的工具方法

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

/*
打开购买物品支付页面
context 上下文
amount 价格字符串
OnPay 点击支付按钮的回调
 */
void openPayView(
    {required BuildContext context,
    required String amount,
    required void Function(String payType) onPay}) {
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
        onPay: onPay,
      ),
    ),
  );
}

typedef PaySuccessCallback = Function();

/*
购买商品
strPayType 支付类型
market_id 物品id
@return PackStr? 已经处理的错误情况
 */
Future<PackStr?> buyMarket(
  BuildContext context, {
  required String payType,
  required int marketId,
}) async {
  final api = getOpenapi().getMarketApi();
  int payTypeArg = 0;
  if (payType == "wechat") {
    payTypeArg = 1;
  }
  if (payType == "alipay") {
    payTypeArg = 2;
  }
  final MarketBuyIn marketBuyIn = MarketBuyIn(
    (b) => b
      ..payType = payTypeArg
      ..marketId = marketId,
  );
  context.showLoading();
  try {
    Response<PackStr> resp = await api.buy(marketBuyIn: marketBuyIn);
    context.hideLoading();
    if (!resp.isSuccess) {
      toastInfo(resp.statusMessage ?? '未知网络错误');
      return null;
    }
    final valid = await RequirementResponseChecker.steam(
      context,
      response: resp,
    ).check();
    if (!valid) {
      return resp.data;
    }
    if (resp.data!.code != 0) {
      toastInfo(resp.data!.msg ?? '未知服务器错误');
      return resp.data;
    }

    return resp.data;
  } catch (e) {
    return null;
  }
}
