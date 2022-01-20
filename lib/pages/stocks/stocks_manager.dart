import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/stocks/selling_stocks.dart';
import 'package:cs2go_app/pages/stocks/steam_to_sell.dart';
import 'package:cs2go_app/pages/stocks/wait_for_sending.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// StocksManagerPage展示的tab
enum StocksManagerPageTab {
  /// 售卖管理
  selling,

  /// steam库存
  stocks,

  /// 等待发货
  waiting
}

class StocksManagerPage extends StatefulWidget {
  final StocksManagerPageTab defaultTab;
  const StocksManagerPage(
      {Key? key, this.defaultTab = StocksManagerPageTab.selling})
      : super(key: key);

  @override
  _StocksManagerPageState createState() => _StocksManagerPageState();
}

class _StocksManagerPageState extends State<StocksManagerPage>
    with TickerProviderStateMixin {
  late TabController _tabController = TabController(
      length: StocksManagerPageTab.values.length,
      vsync: this,
      initialIndex: StocksManagerPageTab.values.indexOf(widget.defaultTab));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 0,
        title: TabBar(
          isScrollable: true,
          labelPadding: EdgeInsets.only(right: 10),
          controller: _tabController,
          labelStyle: TextStyle(
            fontSize: 15.0,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 12.0,
          ),
          tabs: StocksManagerPageTab.values
              .map(stocksManagerPageTabWidgetMapper)
              .toList(),
        ),
      ),
      backgroundColor: AppColors.appBackground,
      body: TabBarView(
        children: [SellingStockPage(), SteamToSellPage(), WaitForSendingPage()],
        controller: _tabController,
      ),
    );
  }

  String stocksManagerPageTabDisplayMapper(StocksManagerPageTab tab) {
    Map<StocksManagerPageTab, String> mapper = {
      StocksManagerPageTab.selling: '正在售卖',
      StocksManagerPageTab.stocks: '从Steam上架',
      StocksManagerPageTab.waiting: '等待发货'
    };
    return mapper[tab] ?? 'NOT_MATCH';
  }

  Widget stocksManagerPageTabWidgetMapper(StocksManagerPageTab tab) {
    final text = stocksManagerPageTabDisplayMapper(tab);
    return Text(
      text,
      style: TextStyle(
        color: AppColors.primaryBtnText,
      ),
    );
  }
}
