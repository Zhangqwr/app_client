import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../../../models/view_model/user_model.dart';

class OrderListItem extends StatelessWidget {
  const OrderListItem({Key? key, required this.data}) : super(key: key);

  final Order data;

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserModel>(context);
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
                    color: AppColors.color666,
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
          Gaps.vGap9,
          // 物品信息
          SizedBox(
            height: AccessoryImageDimens.h98.h,
            child: Row(
              children: [
                AccessoryImage(
                  aspectRatio: AccessoryImageDimens.ratio152_98,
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
                      Text(
                        data.itemName ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.color333,
                        ),
                        maxLines:
                            MediaQuery.of(context).size.width > 375 ? 2 : 1,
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
                                  .insertSymbolAtStart('',user.currency()),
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

          /// 磨损、印花
          AccessoryAbrasionSticker(
            exteriorValue: data.itemSnap?.exteriorValue,
            stickerJson: data.itemSnap?.stickerJson?.toList(),
            enableWear: false,
          ),
        ],
      ),
    );
  }
}
