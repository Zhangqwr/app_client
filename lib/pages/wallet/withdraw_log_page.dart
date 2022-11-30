import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/wallet/models/withdraw_log_model.dart';
import 'package:cs2go_app/pages/wallet/widgets/recharge_withdraw_log_item.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:decimal/decimal.dart';

/// 提现记录页面
class WithdrawLogPage extends StatefulWidget with AppbarBuilder {
  const WithdrawLogPage({Key? key}) : super(key: key);

  @override
  State<WithdrawLogPage> createState() => _WithdrawLogPageState();
}

class _WithdrawLogPageState extends State<WithdrawLogPage> {
  final _model = WithdrawLogModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, S.current.withdrawLog),
      body: Refresher<Withdraw, WithdrawLogModel>(
        model: _model,
        builder: (context, model) {
          return ListView.separated(
            padding: const EdgeInsets.only(
              top: Dimens.gap6,
              bottom: Dimens.gap15,
            ),
            itemBuilder: (context, index) {
              final Withdraw item = model.list[index];
              return RechargeWithdrawLogItem(
                title: getPayTypeText(item.payType!),
                time: item.createTime.formattedByYYYYMMDDHHMM,
                amount: item.amount.toString().insertSymbolAtStart(),
                fee: Decimal.parse(item.fee.toString()),
                status: (item.orderStatus == 1 || item.orderStatus == 2)
                    ? RechargeWithdrawLogItemStatus.processing
                    : item.orderStatus == 4
                        ? RechargeWithdrawLogItemStatus.success
                        : RechargeWithdrawLogItemStatus.failed,
              );
            },
            separatorBuilder: (context, index) {
              return Container(
                height: 6,
                color: AppColors.appBackground,
              );
            },
            itemCount: model.list.length,
          );
        },
      ),
    );
  }
}
