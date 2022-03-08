import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/subjects.dart';

typedef SuggestionMarketListCallback = Function();
// typedef SuggestionMarketListCallback = int Function(bool value);

class SuggestionMarketList extends StatefulWidget {
  const SuggestionMarketList({
    Key? key,
    required this.refreshNotice,
    required this.callback,
  }) : super(key: key);

  final BehaviorSubject<bool>? refreshNotice;

  final SuggestionMarketListCallback callback;

  @override
  State<SuggestionMarketList> createState() => _SuggestionMarketListState();
}

class _SuggestionMarketListState extends State<SuggestionMarketList> {
  StreamSubscription<bool>? listener;
  @override
  void initState() {
    super.initState();
    // 断开
    listener?.cancel();
    // 接收
    listener = widget.refreshNotice?.listen((event) {
      _calculation = getMarketList();
    });
  }

  @override
  void dispose() {
    listener?.cancel();
    super.dispose();
  }

  Future<List<MarketListItemModel>?>? _calculation;

  Future<List<MarketListItemModel>?> getMarketList() async {
    final api = getOpenapi().getMarketApi();
    try {
      Response<PageSteamItem> resp = await api.filterItem(size: 20);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final result = resp.data!.items.asList();
        List<MarketListItemModel> realResult =
            result.map((e) => MarketListItemModel(e)).toList();
        widget.callback();
        return realResult;
      }
    } catch (e) {
      widget.callback();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return // 精选饰品
        FutureBuilder<List<MarketListItemModel>?>(
      future: _calculation,
      builder: (BuildContext context,
          AsyncSnapshot<List<MarketListItemModel>?> snapshot) {
        if (snapshot.data != null) {
          return buildBody(context, snapshot.data!);
        }
        if (snapshot.connectionState == ConnectionState.none ||
            snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 200,
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            ),
          );
        } else {
          if (snapshot.hasError) {
            return const Center(
              child: Text('页面初始化错误'),
            );
          } else {
            return const Center(
              child: Text('暂无数据'),
            );
          }
        }
      },
    );
  }

  Widget buildBody(BuildContext context, List<MarketListItemModel> summery) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                const Text(
                  '精选饰品',
                  style: TextStyle(
                    color: AppColors.titleFontWeightBold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const Expanded(
                  child: Text(''), // 中间用Expanded控件
                ),
                Container(
                  child: InkWell(
                    child: const Text(
                      '更多',
                      style: TextStyle(
                        color: AppColors.titleTitleBold,
                        fontSize: 12,
                      ),
                    ),
                    onTap: () {
                      // 选中商城页面
                      var model = Provider.of<GlobalStore>(context, listen: false);
                      model.setTabBarCurrentIndex(1);
                    },
                  ),
                ),
              ],
            ),
            // 物品列表
            summery == null || summery.length == 0
                ? const Center(
                    child: Text('暂无数据'),
                  )
                : Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: AlignedGridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: summery.length,
                      // 一行的个数
                      crossAxisCount: 2,
                      // 物品之间的距离
                      crossAxisSpacing: 10,
                      // 物品底部的距离
                      mainAxisSpacing: 10,
                      itemBuilder: (context, index) {
                        MarketListItemModel item = summery[index];
                        return buildMarket(context, item);
                      },
                    ),
                  )
          ],
        ),
      ),
    );
  }

  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsCard(
      item: item,
      onTap: () {
        NavigatorUtils.push(
          context,
          LevelDetailsRoute(
            marketHashName: item.base.marketHashName.toString(),
            itemId: item.base.id,
          ),
        );
      },
    );
  }
}
