import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/wallet/models/withdraw_log_model.dart';
import 'package:cs2go_app/pages/wallet/widgets/recharge_withdraw_log_item.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/view_model/user_model.dart';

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
    var user = Provider.of<UserModel>(context);
    return Scaffold(
      appBar: widget.buildAppbar(context, S.current.withdrawLog),
      body: Refresher<int, WithdrawLogModel>(
        model: _model,
        builder: (context, model) {
          return ListView.separated(
            padding: const EdgeInsets.only(
              top: Dimens.gap6,
              bottom: Dimens.gap15,
            ),
            itemBuilder: (context, index) {
              return RechargeWithdrawLogItem(
                title: '支付宝提现',
                time: DateTime.now().formattedByYYYYMMDDHHMM,
                amount: '1000'.insertSymbolAtStart('', user.currency() ),
                status: index % 3 == 0
                    ? RechargeWithdrawLogItemStatus.success
                    : index % 3 == 1
                        ? RechargeWithdrawLogItemStatus.failed
                        : RechargeWithdrawLogItemStatus.processing,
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
