import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/want_creation_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/want/want_accessory_picker_page.dart';
import 'package:cs2go_app/pages/want/want_doing_page.dart';
import 'package:cs2go_app/pages/want/want_log.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:cs2go_app/widgets/custom_app_bar/tab_app_bar.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

/// WantTabsPage展示的tab
enum WantTabsPageTab {
  /// 正在求购
  launch,

  /// 求购记录
  log,

  /// 发起求购
  recv
}

/// 求购页面
class WantTabsPage extends StatefulWidget {
  final WantTabsPageTab defaultTab;

  const WantTabsPage({Key? key, this.defaultTab = WantTabsPageTab.launch})
      : super(key: key);

  @override
  _WantTabsPageState createState() => _WantTabsPageState();
}

class _WantTabsPageState extends State<WantTabsPage>
    with TickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: WantTabsPageTab.values.length,
    vsync: this,
    initialIndex: WantTabsPageTab.values.indexOf(widget.defaultTab),
  );

  /// 监听求购成功放回详情的操作
  late final StreamSubscription<WantCreationEvent> refreshWantHaveInHandList;

  @override
  void initState() {
    super.initState();
    refreshWantHaveInHandList = eventBusUtil.on((event) async {
      _tabController.index = 0;
    });
  }

  @override
  void dispose() {
    super.dispose();
    refreshWantHaveInHandList.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TabAppBar(
        context: context,
        tabs: WantTabsPageTab.values
            .map(_stocksManagerPageTabDisplayMapper)
            .toList(),
        tabController: _tabController,
        leading: const CustomBackButton(),
        actions: [
          // buildAppBarActionBtnOffer(context),
          BtnNavBarGameChange(
            superContext: context,
          ),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: TabBarView(
        children: const [
          WantDoingPage(),
          WantLogPage(),
          WantAccessoryPickerPage(),
        ],
        controller: _tabController,
      ),
    );
  }

  String _stocksManagerPageTabDisplayMapper(WantTabsPageTab tab) {
    Map<WantTabsPageTab, String> mapper = {
      WantTabsPageTab.launch: S.current.wanting,
      WantTabsPageTab.log: S.current.wantRecords,
      WantTabsPageTab.recv: S.current.wantLaunch
    };
    return mapper[tab] ?? 'NOT_MATCH';
  }
}
