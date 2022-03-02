import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

class OrdersWantReceivingItem extends StatelessWidget {
  const OrdersWantReceivingItem({Key? key, required this.data})
      : super(key: key);

  final Wanted data;

  @override
  Widget build(BuildContext context) {
    print("build ${data.itemName}");
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 创建时间
          Container(
            padding: EdgeInsets.symmetric(vertical: Dimens.gap_dp10),
            child: Text(
              data.createTime.formattedByYYYYMMDDHHMM,
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF282828),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // 物品信息
          Container(
            height: 52,
            child: Row(
              children: [
                AccessoryImage(
                  aspectRatio: 80 / 52,
                  url: SteamUtils.buildImage(withToken: data.itemIcon ?? ''),
                  borderRadius: AccessoryImage.defaultBorderRadius,
                ),
                SizedBox(
                  width: Dimens.gap_dp15,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: Dimens.gap_dp4,
                      ),
                      Text(
                        data.itemName ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF666666),
                          ),
                          children: [
                            TextSpan(text: '求购价格：'),
                            TextSpan(
                              text: "￥${data.amount}",
                              style: TextStyle(
                                color: AppColors.primaryYellow,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: Dimens.gap_dp4,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          // 间隔
          SizedBox(
            height: Dimens.gap_dp15,
          ),
          // 计时
          Container(
            height: 33,
            decoration: BoxDecoration(
              borderRadius: AccessoryImage.defaultBorderRadius,
              color: Color(0xFFF6F7FA),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
              child: Row(
                children: [
                  Counter(
                    times: 10,
                    builder: (BuildContext context, int count) {
                      return Text(
                        count.counterFormatted,
                        style: TextStyle(
                          color: AppColors.primaryYellow,
                          fontSize: 14,
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    width: Dimens.gap_dp15,
                  ),
                  Text(
                    '等待您收货',
                    style: TextStyle(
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
          SizedBox(
            height: Dimens.gap_dp10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [YellowButtonWidget(text: '立即收货', onPressed: () {})],
          ),
          // 间隔
          SizedBox(
            height: Dimens.gap_dp15,
          ),
        ],
      ),
    );
  }
}
