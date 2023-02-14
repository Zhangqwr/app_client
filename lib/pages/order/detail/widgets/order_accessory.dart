import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 基础内容（订单详情，图片、名称、磨损度等）
class OrderAccessory extends StatelessWidget {
  const OrderAccessory({Key? key, required this.order}) : super(key: key);

  final Order order;

  @override
  Widget build(BuildContext context) {
    final stickers = order.itemSnap?.stickerJson?.asList() ?? [];
    return CustomGestureDetector(
      onTap: () {
        final appAsset = order.itemSnap!.appAsset;
        if (appAsset != null) {
          turnToSecondaryDetails(
              context: context,
              appAsset: null,
              hashName: null,
              steamAppAsset: order.itemSnap!.appAsset);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.screenPadding,
        ),
        color: Colors.white,
        child: Column(
          children: [
            Gaps.vGap10,
            SizedBox(
              height: AccessoryImageDimens.hW210.customFit,
              child: Row(
                children: [
                  AccessoryImage(
                    url: SteamUtils.buildImage(
                        withToken: order.itemSnap?.imgUrl),
                    appId: order.itemSnap?.appId,
                    aspectRatio: AccessoryImageDimens.ratio_w210,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(
                    width: Dimens.gap15,
                  ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.topLeft,
                      padding: const EdgeInsets.only(
                        top: 2,
                      ),
                      child: Text(
                        order.marketHashName!,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                      ),
                    ),
                  )
                ],
              ),
            ),
            // 磨损度、印花、款式
            AccessoryAbrasionSticker(
              exteriorValue: order.itemSnap!.exteriorValue,
              stickerJson: stickers,
              phaseValue: order.itemSnap?.phaseName,
              phaseColor: order.itemSnap?.phaseColor,
            ),
          ],
        ),
      ),
    );
  }
}
