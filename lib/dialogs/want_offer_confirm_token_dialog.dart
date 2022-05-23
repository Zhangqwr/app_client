import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';

/// 前往steam确认报价弹窗
presentSteamConfirmTokenDialog(
  BuildContext context, {
  required int total,
  required int success,
  DateTime? buyerJoinTime,
  BehaviorSubject<String>? dynamicTitle,
  BehaviorSubject<bool>? dynamicEnable,
}) {
  AppDialog(
    barrierDismissible: false,
    title: S.current.toSteamConfirm,
    delayed: AppDialog.defaultDelay,
    contentWidgets: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.current.sendSucAndThirtyMinutesToConfirm),
          Padding(
            padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
            child: Column(
              children: [
                RichText(
                  text: TextSpan(
                    text: '${S.current.supplySuc}：',
                    style: const TextStyle(color: Color(0xff333333)),
                    children: [
                      TextSpan(
                        text: '$success ',
                        style: const TextStyle(
                          color: AppColors.primaryYellow,
                        ),
                      ),
                      TextSpan(
                        text: S.current.piece,
                      ),
                    ],
                  ),
                ),
                if (total != success)
                  RichText(
                    text: TextSpan(
                      text: '${S.current.supplyError}：',
                      style: const TextStyle(color: Color(0xff333333)),
                      children: [
                        TextSpan(
                          text: '${total - success} ',
                          style: const TextStyle(
                            color: AppColors.alarmRed,
                          ),
                        ),
                        TextSpan(
                          text: S.current.piece,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Text(S.current.checkBuyerMsgAndWaitBuyerReceive),
          if (buyerJoinTime != null)
            RichText(
              text: TextSpan(
                text: S.current.otherPartyJoinSteamTime,
                style: const TextStyle(color: Color(0xff333333)),
                children: [
                  TextSpan(
                    text: buyerJoinTime.formattedByYYYYMMDDHHMMSS,
                    style: const TextStyle(
                      color: AppColors.primaryYellow,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () async {
          Navigator.pop(context, false);
        },
        dynamicTitle: dynamicTitle,
        enabled: dynamicEnable,
      ),
    ],
  ).present(context);
}
