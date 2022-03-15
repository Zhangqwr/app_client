import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/stocks/selling_stocks.dart';
import 'package:cs2go_app/pages/stocks/steam_to_sell.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/tab_app_bar.dart';
import 'package:flutter/material.dart';

/// StocksManagerPage展示的tab
enum StocksManagerPageTab {
  /// 售卖管理
  selling,

  /// steam库存
  stocks,

  /// 等待发货
  // waiting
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
  late final TabController _tabController = TabController(
    length: StocksManagerPageTab.values.length,
    vsync: this,
    initialIndex: StocksManagerPageTab.values.indexOf(widget.defaultTab),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TabAppBar(
        context: context,
        tabs: StocksManagerPageTab.values
            .map(_stocksManagerPageTabDisplayMapper)
            .toList(),
        tabController: _tabController,
        actions: [
          buildAppBarActionBtnOffer(context),
          buildAppBarActionBtnMessage(context),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: TabBarView(
        children: [
          SellingStockPage(),
          const SteamToSellPage(),
          // const BuyLogPage(
          //   orderBySell: true,
          //   orderFilterType: OrderStatusEnum.waitSend,
          //   enableNavigationBar: false,
          // ),
        ],
        controller: _tabController,
      ),
    );
  }

  String _stocksManagerPageTabDisplayMapper(StocksManagerPageTab tab) {
    Map<StocksManagerPageTab, String> mapper = {
      StocksManagerPageTab.selling: '正在售卖',
      StocksManagerPageTab.stocks: '从Steam上架',
      // StocksManagerPageTab.waiting: '等待发货'
    };
    return mapper[tab] ?? 'NOT_MATCH';
  }
}
