import 'package:openapi/openapi.dart';


class WalletFlowLogModel {
  final AccountingFlow base;

  WalletFlowLogModel(this.base);

  /// 订单创建时间
  DateTime get createTime => base.createTime;

  /// 同一天的订单
  List<AccountingFlow> get childrenList => [];

}