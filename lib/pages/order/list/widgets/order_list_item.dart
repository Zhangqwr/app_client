import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 订单列表Item
class OrderListItem extends StatelessWidget {
  const OrderListItem({Key? key, required this.data}) : super(key: key);

  final Order data;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(
        left: Dimens.screenPadding,
        right: Dimens.screenPadding,
        bottom: Dimens.screenPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 创建时间
          SizedBox(
            height: 30,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  data.createTime.formattedByYYYYMMDDHHMM,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.color666,
                  ),
                ),
                const Spacer(),
                Text(
                  data.getTips().hintLabel ?? '',
                  style: TextStyle(
                    fontSize: 12,
                    color: data.isSuccess
                        ? AppColors.okGreen
                        : data.isFailed
                            ? AppColors.alarmRed
                            : AppColors.color333,
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1,
          ),
          Gaps.vGap9,
          // 物品信息
          SizedBox(
            height: AccessoryImageDimens.w152.customFit /
                AccessoryImageDimens.ratio_w152,
            // width: AccessoryImageDimens.w152.customFit,
            child: Row(
              children: [
                AccessoryImage(
                  aspectRatio: AccessoryImageDimens.ratio_w152,
                  url: SteamUtils.buildImage(
                      withToken: data.itemSnap?.imgUrl ?? ''),
                  appId: data.itemSnap?.appId,
                  borderRadius: AccessoryImage.defaultBorderRadius,
                ),
                const SizedBox(
                  width: Dimens.gap15,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.localMarket ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.color333,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF666666),
                          ),
                          children: [
                            TextSpan(
                              text: data.amount
                                  .toStringAsFixed(2)
                                  .insertSymbolAtStart(),
                              style: const TextStyle(
                                color: AppColors.primaryYellow,
                                fontSize: 13,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花、款式
          AccessoryAbrasionSticker(
            exteriorValue: data.itemSnap?.exteriorValue,
            stickerJson: data.itemSnap?.stickerJson?.toList(),
            phaseValue: data.itemSnap?.phaseName,
            phaseColor: data.itemSnap?.phaseColor,
            enableWear: false,
          ),
        ],
      ),
    );
  }
}
