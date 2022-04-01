import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class OrderListItem extends StatelessWidget {
  const OrderListItem({Key? key, required this.data}) : super(key: key);

  final Order data;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(
        left: Dimens.gap15,
        right: Dimens.gap15,
        bottom: Dimens.gap15,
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
                    color: AppColors.darkerText,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  data.getTips().label ?? '',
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
          Gaps.vGap8,
          // 物品信息
          SizedBox(
            height: 52,
            child: Row(
              children: [
                AccessoryImage(
                  aspectRatio: 80 / 52,
                  url: SteamUtils.buildImage(
                      withToken: data.itemSnap?.imgUrl ?? ''),
                  borderRadius: AccessoryImage.defaultBorderRadius,
                ),
                const SizedBox(
                  width: Dimens.gap15,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: Dimens.gap4,
                      ),
                      Text(
                        data.itemName ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.color333,
                        ),
                      ),
                      const Spacer(),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF666666),
                          ),
                          children: [
                            TextSpan(text: '${S.of(context).wantPrice}：'),
                            TextSpan(
                              text: data.amount
                                  .toStringAsFixed(2)
                                  .insertSymbolAtStart(),
                              style: const TextStyle(
                                color: AppColors.primaryYellow,
                                fontSize: 11,
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: Dimens.gap4,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花
          if ((data.itemSnap?.exteriorValue ?? 0) > 0 ||
              data.itemSnap?.stickerJson != null)
            Row(
              children: [
                if ((data.itemSnap?.exteriorValue ?? 0) > 0)
                  Flexible(
                    flex: 3,
                    child: AccessoryAbrasion(
                      value: (data.itemSnap?.exteriorValue?.toDouble() ?? 0),
                      enableText: true,
                    ),
                  ),
                Flexible(
                  child: Container(),
                ),
                if (data.itemSnap?.stickerJson != null)
                  AccessorySticker(
                    urls: data.itemSnap?.stickerJson?.toList() ?? [],
                  )
              ],
            ),
        ],
      ),
    );
  }
}
