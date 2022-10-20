import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/pages/section/widgets/ornaments_discount_card.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
套装卡片标识视图
*/
class OrnamentsSuitCard extends StatelessWidget {
  final SuitWithItems item;
  final GestureTapCallback? onTap;

  const OrnamentsSuitCard({Key? key, required this.item, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    const double borderRadius = 4;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          // decoration: const BoxDecoration(
          //   color: Colors.white, // 底色
          // ),
          child: Stack(
            children: [
              Column(
                children: <Widget>[
                  // 套装名
                  Text(item.name),
                  OrnamentsCard(
                    item: MarketListItemModel(item.suitItems![0]),
                    onTap: () {
                      NavigatorUtils.push(
                        context,
                        AccessoryCategoryDetailPageRoute(
                          marketHashName: item.suitItems![0].marketHashName.toString(),
                        ),
                      );
                    },
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  String formatNumberShow(int? number) {
    int result = number ?? 0;
    if (result > 99) {
      return '99+';
    } else {
      return '$result';
    }
  }
}
