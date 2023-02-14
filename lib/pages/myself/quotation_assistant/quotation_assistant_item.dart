import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import '../../order/order_fail_reason.dart';

typedef QuotationAssistantItemAction = void Function(Order order);

class QuotationAssistantItem extends StatelessWidget {
  const QuotationAssistantItem({
    Key? key,
    required this.item,
    required this.action,
    this.footer,
  }) : super(key: key);
  final Order item;

  final QuotationAssistantItemAction action;

  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final tips = item.getTips();
    final disableActions = [
      OrderStatusActionType.confirmToken,
    ];
    final content = SizedBox(
      height:
          AccessoryImageDimens.w152.customFit / AccessoryImageDimens.ratio_w152,
      child: Row(
        children: [
          AccessoryImage(
            aspectRatio: AccessoryImageDimens.ratio_w152,
            url: SteamUtils.buildImage(
              withToken: item.itemSnap?.imgUrl ?? '',
            ),
            appId: item.itemSnap?.appId,
            borderRadius: AccessoryImage.defaultBorderRadius,
          ),
          Gaps.hGap15,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.localMarket ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.color333,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),

                /// 卖家显示steam注册日期
                if (tips.hasAction && item.isSeller)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconFont(
                        IconNames.icon_steam_1,
                        size: 10,
                      ),
                      Gaps.hGap4,
                      Text(
                        "${S.current.joinedSteam} ${item.buyerSteamTime != null ? item.buyerSteamTime!.formattedByYYYYMMDD : ""}",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.color666,
                        ),
                      )
                    ],
                  ),
                if (tips.action == OrderStatusActionType.confirmToken)
                  Text(
                    tips.hintLabel ?? "",
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.color666,
                    ),
                  ),
                if (tips.hasAction && item.isBuyer)
                  Text(
                    S.current.receiveGoodsNoConfirmSteamJoinTime,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.color666,
                    ),
                  ),

                /// 失败原因
                if (item.isFailed)
                  Text(
                    "${item.failReason ?? CommonFailCodeStatusExtension.getErrorDescByCode(item.failCode)}",
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.alarmRed,
                    ),
                  )
                else if (item.isSuccess)
                  Text(
                    tips.hintLabel ?? "",
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.okGreen,
                    ),
                  )
              ],
            ),
          ),
          if (tips.action != null &&
              disableActions.indexOf(tips.action!) == -1) ...[
            Gaps.hGap15,
            AppButton.positive(
              onPressed: () {
                action(item);
              },
              text: item.getTips().actionLabel,
            ),
          ],
        ],
      ),
    );
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: footer == null
          ? content
          : Column(
              children: [content, footer!],
            ),
    );
  }
}
