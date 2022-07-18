import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';

/// 最近交易（首页）
class LastTrade extends StatefulWidget {
  const LastTrade({Key? key, required this.data, this.totalOrderNum})
      : super(key: key);
  final List<RecentOrder> data;

  final int? totalOrderNum;

  @override
  _LastTradeState createState() => _LastTradeState();
}

class _LastTradeState extends State<LastTrade> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(
              top: 10,
              bottom: 8,
              left: Dimens.screenPadding,
              right: Dimens.screenPadding),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 32.customFit,
                color: AppColors.primaryYellow,
              ),
              Gaps.hGap8,
              Expanded(
                child: Text(
                  S.current.recentOrders,
                  style: TextStyle(
                    color: AppColors.color000,
                    fontWeight: FontWeight.bold,
                    fontSize: 32.customFit,
                  ),
                ),
              ),
              if (widget.totalOrderNum != null && widget.totalOrderNum! > 0)
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.fromHex('#F7E6DE', alpha: 0.4),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: RichTextBuilder.build(
                      S.current.recentOrderNumbers(
                          "{ ${NumberFormat("#,##0", "en_US").format(widget.totalOrderNum ?? 0)} }"),
                      fontSize: 22.customFit,
                      color: AppColors.color333,
                      highlightFontSize: 22.customFit),
                ),
            ],
          ),
        ),
        // 物品列表
        Container(
          height: 77,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
            itemCount: widget.data.length,
            itemBuilder: (context, index) {
              final item = widget.data[index];
              return LastTradeItem(
                data: item,
              );
            },
            separatorBuilder: (context, index) => const Divider(
              indent: 8,
            ),
          ),
        )
      ],
    );
  }
}

/// 最近交易的单个Item
class LastTradeItem extends StatelessWidget {
  final RecentOrder data;

  const LastTradeItem({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 153 / 77,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(6)),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: Stack(
            children: [
              Positioned(
                  top: -1,
                  left: -1,
                  width: 120.customFit,
                  height: 120.customFit,
                  child: Image(
                    image:
                        Assets.images.home.recentRecordItemBg.toImageProvider,
                  )),
              Positioned(
                  child: Container(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 价格
                    GetPriceShowWidget(
                        price: data.price.toDoubleOr(0),
                        currency: data.currency),
                    // 买家信息
                    Row(
                      children: [
                        // SizedBox(
                        //   width: 22.customFit,
                        //   height: 22.customFit,
                        //   child: ClipOval(
                        //     child: NetImage(
                        //       fit: BoxFit.cover,
                        //       placeholder:
                        //           Assets.images.my.defaultAvatar.toImageProvider,
                        //       url:
                        //           'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fc-ssl.duitang.com%2Fuploads%2Fblog%2F202111%2F26%2F20211126105820_273b6.thumb.1000_0.jpeg&refer=http%3A%2F%2Fc-ssl.duitang.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1660457771&t=96fe94a92c378cbf6b9db66f7682442b',
                        //     ),
                        //   ),
                        // ),
                        // Gaps.hGap5,
                        Expanded(
                          child: Text(
                            data.name ?? '',
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20.customFit,
                              color: AppColors.color999,
                            ),
                          ),
                        ),
                        Gaps.hGap5,
                        Text(
                          data.createTime?.formatDateRangeShow ?? '',
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 20.customFit,
                            color: AppColors.color999,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}
