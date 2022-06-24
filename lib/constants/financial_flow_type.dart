import 'package:cs2go_app/generated/l10n.dart';

/// 类型 1-充值 2-提现 3-购买 4-售卖 5-求购
String getFinancialFlowType(int type, num amount) {
  String result = '';
  switch (type) {
    case 1:
      result = S.current.walletOrderRecharge;
      break;
    case 2:
      result = S.current.walletOrderWithdrawal;
      break;
    case 3:
    case 6:
      result = S.current.commonBtnTitleBuy;
      if (amount > 0) {
        result = S.current.commonBtnTitleSell;
      }
      break;
    case 4:
      result = S.current.sellingGoods;
      break;
    case 5:
      result = S.current.commonBtnTitleWant;
      if (amount > 0) {
        result = S.current.commonBtnTitleSupply;
      }
      break;
    case 7:
      result = S.current.serviceCharge;
      break;
    case 8:
      result = S.current.refund;
      break;
    case 9:
      result = S.current.award;
      break;
    case 10:
      result = S.current.contractDamage;
      break;
    default:
      break;
  }
  return result;
}
