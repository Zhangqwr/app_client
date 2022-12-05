import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class QuotationAssistantItem extends StatefulWidget {
  const QuotationAssistantItem({Key? key, required this.item})
      : super(key: key);
  final Order item;

  @override
  _QuotationAssistantItemState createState() => _QuotationAssistantItemState();
}

class _QuotationAssistantItemState extends State<QuotationAssistantItem> {
  Order get item => widget.item;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: SizedBox(
        height: AccessoryImageDimens.w152.customFit /
            AccessoryImageDimens.ratio152_98,
        child: Row(
          children: [
            AccessoryImage(
              aspectRatio: AccessoryImageDimens.ratio152_98,
              url: SteamUtils.buildImage(
                withToken: item.itemSnap?.imgUrl ?? '',
              ),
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
                  if (item.isSeller)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconFont(
                          IconNames.icon_steam_1,
                          size: 10,
                        ),
                        Gaps.hGap4,
                        Text(
                          "加入Steam ${item.buyerSteamTime != null ? item.buyerSteamTime!.formattedByYYYYMMDD : ""}",
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.color666,
                          ),
                        )
                      ],
                    )
                ],
              ),
            ),
            Gaps.hGap15,
            AppButton.positive(
              onPressed: () {},
              text: item.getTips().actionLabel,
            ),
          ],
        ),
      ),
    );
  }
}
