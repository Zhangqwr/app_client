import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/wallet/models/recharge_log_model.dart';
import 'package:cs2go_app/pages/wallet/widgets/recharge_withdraw_log_item.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../models/view_model/user_model.dart';

/// 充值记录页面
class RechargeLogPage extends StatefulWidget with AppbarBuilder {
  const RechargeLogPage({Key? key}) : super(key: key);

  @override
  State<RechargeLogPage> createState() => _RechargeLogPageState();
}

class _RechargeLogPageState extends State<RechargeLogPage> {
  final _model = RechargeLogModel();

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserModel>();
    return Scaffold(
      appBar: widget.buildAppbar(context, S.current.rechargeLog),
      body: Refresher<Recharge, RechargeLogModel>(
        model: _model,
        builder: (context, model) {
          return ListView.separated(
            padding: const EdgeInsets.only(
              top: Dimens.gap6,
              bottom: Dimens.gap15,
            ),
            itemBuilder: (context, index) {
              final Recharge item = model.list[index];
              return RechargeWithdrawLogItem(
                title: payTypeTexts[item.payType!],
                time: item.createTime.formattedByYYYYMMDDHHMM,
                amount: item.amount
                    .toString()
                    .insertSymbolAtStart('', user.currency()),
                status: item.orderStatus == 1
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
