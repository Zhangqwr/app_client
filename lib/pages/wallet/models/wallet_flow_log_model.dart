import 'package:openapi/openapi.dart';

class WalletFlowLogModel {
  final AccountingFlow base;

  List<AccountingFlow> childrenList = [];

  WalletFlowLogModel(this.base) {
    childrenList.add(this.base);
  }

  /// 订单创建时间
  DateTime get createTime => base.createTime;
}
