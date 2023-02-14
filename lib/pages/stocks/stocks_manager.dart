import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/selling_stocks.dart';
import 'package:cs2go_app/pages/stocks/steam_to_sell.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_app_bar/tab_app_bar.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

/// StocksManagerPage展示的tab
enum StocksManagerPageTab {
  /// steam库存
  stocks,

  /// 售卖管理
  selling,

  /// 等待发货
  // waiting
}

class StocksManagerPage extends StatefulWidget {
  final StocksManagerPageTab defaultTab;

  /// 是否作为根页面。影响顶部的布局。默认false
  final bool asRootPage;

  const StocksManagerPage({
    Key? key,
    this.defaultTab = StocksManagerPageTab.stocks,
    this.asRootPage = false,
  }) : super(key: key);

  @override
  _StocksManagerPageState createState() => _StocksManagerPageState();
}

class _StocksManagerPageState extends State<StocksManagerPage>
    with TickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: StocksManagerPageTab.values.length,
    vsync: this,
    initialIndex: StocksManagerPageTab.values.indexOf(widget.defaultTab),
  )..addListener(
      () {
        eventBusUtil.emit(HiddenOverlayEvent());
      },
    );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TabAppBar(
        context: context,
        tabs: StocksManagerPageTab.values.map(_tabTitleMapper).toList(),
        tabController: _tabController,
        leading: widget.asRootPage ? null : const CustomBackButton(),
        padding: widget.asRootPage
            ? const EdgeInsets.symmetric(
                horizontal: Dimens.screenPadding,
              )
            : null,
        actions: [
          buildAppBarActionBtnOffer(context),
          buildAppBarActionBtnMessage(context),
          BtnNavBarGameChange(
            superContext: context,
          ),
        ],
      ),
      backgroundColor: AppColors.mainContentBackground,
      body: TabBarView(
        children: StocksManagerPageTab.values.map(_pageMapper).toList(),
        controller: _tabController,
      ),
    );
  }

  String _tabTitleMapper(StocksManagerPageTab tab) {
    switch (tab) {
      case StocksManagerPageTab.stocks:
        return S.of(context).fromSteamRelease;
      case StocksManagerPageTab.selling:
        return S.of(context).selling;
    }
  }

  Widget _pageMapper(StocksManagerPageTab tab) {
    switch (tab) {
      case StocksManagerPageTab.stocks:
        return const SteamToSellPage();
      case StocksManagerPageTab.selling:
        return SellingStockPage();
    }
  }
}
