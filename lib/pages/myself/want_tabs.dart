import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/myself/want_launch.dart';
import 'package:cs2go_app/pages/myself/want_log.dart';
import 'package:cs2go_app/pages/myself/want_recv.dart';
import 'package:cs2go_app/widgets/tab_app_bar.dart';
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

class WantTabsPage extends StatefulWidget {
  final WantTabsPageTab defaultTab;

  const WantTabsPage({Key? key, this.defaultTab = WantTabsPageTab.launch})
      : super(key: key);

  @override
  _WantTabsPageState createState() => _WantTabsPageState();
}

class _WantTabsPageState extends State<WantTabsPage>
    with TickerProviderStateMixin {
  late TabController _tabController = TabController(
    length: WantTabsPageTab.values.length,
    vsync: this,
    initialIndex: WantTabsPageTab.values.indexOf(widget.defaultTab),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TabAppBar(
        context: context,
        tabs: WantTabsPageTab.values
            .map(_stocksManagerPageTabDisplayMapper)
            .toList(),
        tabController: _tabController,
      ),
      backgroundColor: AppColors.appBackground,
      body: TabBarView(
        children: [WantLaunchPage(), WantLogPage(), WantRecvPage()],
        controller: _tabController,
      ),
    );
  }

  String _stocksManagerPageTabDisplayMapper(WantTabsPageTab tab) {
    Map<WantTabsPageTab, String> mapper = {
      WantTabsPageTab.launch: '正在求购',
      WantTabsPageTab.log: '求购记录',
      WantTabsPageTab.recv: '发起求购'
    };
    return mapper[tab] ?? 'NOT_MATCH';
  }
}
