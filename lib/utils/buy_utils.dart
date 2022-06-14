// 购买相关的工具方法

import 'package:cs2go_app/generated/l10n.dart';

// 支付类型文本字典
String getPayTypeText(int type) {
  List<String> payTypeTexts = [
    S.current.balancePay,
    S.current.aliPay,
    S.current.wechatPay,
    S.current.applePay,
    "Prompt Pay",
    S.current.bankAgent,
    S.current.unknownWay,
    S.current.unknownWay,
    S.current.unknownWay,
    S.current.unknownWay,
  ];
  return payTypeTexts[type];
}
