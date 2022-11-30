import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:decimal/decimal.dart';

enum RechargeWithdrawLogItemStatus {
  processing,
  success,
  failed,
}

class RechargeWithdrawLogItem extends StatelessWidget {
  const RechargeWithdrawLogItem({
    Key? key,
    required this.title,
    required this.time,
    required this.amount,
    required this.fee,
    required this.status,
  }) : super(key: key);

  final String title;
  final String time;
  final String amount;
  final Decimal fee;
  final RechargeWithdrawLogItemStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 60,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.screenPadding,
      ),
      child: Row(
        children: [
          /// 时间
          SizedBox(
            width: 150,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    color: AppColors.color333,
                    fontSize: 11,
                  ),
                ),
                Gaps.vGap5,
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          /// 金额
          Text(amount +
              ((fee.compareTo(Decimal.zero) > 0)
                  ? "(" +
                      S.current.serviceFee +
                      ":" +
                      (fee.toString().insertSymbolAtStart()) +
                      ")"
                  : "")),

          /// 状态
          Expanded(
            child: Text(
              status == RechargeWithdrawLogItemStatus.success
                  ? S.current.success
                  : status == RechargeWithdrawLogItemStatus.failed
                      ? S.current.fail
                      : S.current.processing,
              style: TextStyle(
                fontSize: 12,
                color: status == RechargeWithdrawLogItemStatus.success
                    ? AppColors.okGreen
                    : status == RechargeWithdrawLogItemStatus.failed
                        ? AppColors.alarmRed
                        : AppColors.color333,
              ),
              textAlign: TextAlign.right,
            ),
          )
        ],
      ),
    );
  }
}
