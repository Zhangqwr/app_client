import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/routes/routes_root.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

typedef SuggestionMarketListCallback = Function();
// typedef SuggestionMarketListCallback = int Function(bool value);

/// 精选饰品（首页）
class SuggestionMarketList extends StatefulWidget {
  const SuggestionMarketList({Key? key, this.data}) : super(key: key);

  final List<MarketListItemModel>? data;

  @override
  State<SuggestionMarketList> createState() => _SuggestionMarketListState();
}

class _SuggestionMarketListState extends State<SuggestionMarketList> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimens.screenPadding),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 32.customFit,
                decoration: BoxDecoration(
                  gradient: primaryVerticalGradient,
                ),
              ),
              Gaps.hGap8,
              Expanded(
                child: Text(
                  S.current.carefullyOrnaments,
                  style: TextStyle(
                    color: AppColors.color000,
                    fontWeight: FontWeight.bold,
                    fontSize: 32.customFit,
                  ),
                ),
              ),
              InkWell(
                child: Row(
                  children: [
                    Text(
                      S.current.more,
                      style: const TextStyle(
                        color: AppColors.titleTitleBold,
                        fontSize: 12,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: IconFont(
                        IconNames.icon_more,
                        size: 7,
                        color: '#ABABAB',
                      ),
                    )
                  ],
                ),
                onTap: () {
                  EventTrackerHome.clickRecommendMoreBtn();
                  // 选中商城页面
                  if (UserModel.isLogin()) {
                    eventBusUtil.emit(
                        TabBarSelectChangeEvent(RootTabRoutesName.mallTab));
                  } else {
                    NavigatorUtils.pushNamed(context, LoginRouteNames.login);
                  }
                },
              ),
            ],
          ),
          // 物品列表
          Container(
            margin: const EdgeInsets.only(top: 10),
            child: AlignedGridView.count(
              padding: const EdgeInsets.only(top: 0),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.data!.length,
              // 一行的个数
              crossAxisCount: 2,
              // 物品之间的距离
              crossAxisSpacing: 10,
              // 物品底部的距离
              mainAxisSpacing: 10,
              itemBuilder: (context, index) {
                MarketListItemModel item = widget.data![index];
                return buildMarket(context, item);
              },
            ),
          )
        ],
      ),
    );
  }

  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsCard(
      item: item,
      onTap: () {
        NavigatorUtils.push(
          context,
          AccessoryCategoryDetailPageRoute(
            marketHashName: item.base.marketHashName.toString(),
          ),
        );
      },
    );
  }
}
