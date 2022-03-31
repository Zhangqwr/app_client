import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

class OrderListItem extends StatelessWidget {
  const OrderListItem({Key? key, required this.data}) : super(key: key);

  final Order data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimens.gap15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 创建时间
          Container(
            padding: const EdgeInsets.symmetric(vertical: Dimens.gap10),
            child: Text(
              data.createTime.formattedByYYYYMMDDHHMM,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF282828),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // 物品信息
          SizedBox(
            height: 52,
            child: Row(
              children: [
                AccessoryImage(
                  aspectRatio: 80 / 52,
                  url: SteamUtils.buildImage(withToken: data.itemIcon ?? ''),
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
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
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
          // 间隔
          const SizedBox(
            height: Dimens.gap15,
          ),
          // 计时
          Container(
            height: 33,
            decoration: BoxDecoration(
              borderRadius: AccessoryImage.defaultBorderRadius,
              color: const Color(0xFFF6F7FA),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimens.gap15),
              child: Row(
                children: [
                  Counter(
                    times: 10,
                    builder: (BuildContext context, int count) {
                      return Text(
                        count.counterFormatted,
                        style: const TextStyle(
                          color: AppColors.primaryYellow,
                          fontSize: 14,
                        ),
                      );
                    },
                  ),
                  const SizedBox(
                    width: Dimens.gap15,
                  ),
                  Text(
                    S.of(context).waitYourReceive,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF111111),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 间隔
          const SizedBox(
            height: Dimens.gap10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              YellowButtonWidget(
                  text: S.of(context).immediatelyReceive, onPressed: () {})
            ],
          ),
          // 间隔
          const SizedBox(
            height: Dimens.gap15,
          ),
        ],
      ),
    );
  }
}
