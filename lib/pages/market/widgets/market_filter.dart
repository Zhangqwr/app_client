import 'dart:math';

import 'package:app_client/provider/market_filter_model.dart';
import 'package:app_client/utils/renderBoxUtil.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MarketFilterWidget extends StatefulWidget {
  const MarketFilterWidget({Key? key}) : super(key: key);

  @override
  _MarketFilterWidgetState createState() => _MarketFilterWidgetState();
}

class _MarketFilterWidgetState extends State<MarketFilterWidget>
    with TickerProviderStateMixin {
  late TabController _tabController;

  /// 为了获取更准确的测量高度(测量的高度为当前界面的相对位置，所以如果滑动会影响精确度)
  late ScrollPhysics _scrollPhysics;
  final _scrollController = ScrollController();
  final _contentViewKey = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(vsync: this, length: 0);

    /*
    完善步骤
    1、不让滑动
    _scrollPhysics = NeverScrollableScrollPhysics();
    2、获取完偏移量之后，就需要让滑动
    _scrollPhysics = AlwaysScrollableScrollPhysics();
    */
    _scrollPhysics = AlwaysScrollableScrollPhysics();

    /// 添加滑动监听
    _scrollController.addListener(_scrollerListener);

    print('打开筛选器');

    _getOffset();
  }

  void _scrollerListener() {
    final model = Provider.of<MarketFilterModel>(context, listen: false);
    var scrollY = _scrollController.position.pixels;

    // 默认最后一个，然后从第一个比对，比对不上就代表是最后一个。
    var tabIndex = model.widgetHeights.length - 1;
    for (int i = 0; i < model.widgetHeights.length; i++) {
      final currentItemOffset = model.widgetHeights[i];
      if (scrollY < currentItemOffset) {
        tabIndex = i - 1;
        break;
      }
    }
    tabIndex = tabIndex < 0 ? 0 : tabIndex;

    // print('${tabIndex}, ${scrollY}');

    model.setTabIndex(tabIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, MarketFilterModel model, child) {
      _tabController = TabController(
          vsync: this, length: model.tabs.length, initialIndex: model.tabIndex);

      return Container(
        color: Colors.red,
        child: SafeArea(
          child: Column(
            children: <Widget>[
              _buildTabBar(model),
              Expanded(
                child: _buildContentView(model),
                flex: 1,
              ),
              _buildBottomActionsWidget()
            ],
          ),
        ),
      );
    });
  }

  void showPhoto(BuildContext context, Widget image) {
    Navigator.push(context,
        MaterialPageRoute<void>(builder: (BuildContext context) {
      return GestureDetector(
        child: SizedBox.expand(
          child: Hero(
            tag: image,
            child: image,
          ),
        ),
        onTap: () {
          Navigator.maybePop(context);
        },
      );
    }));
  }

  Widget _buildTabBar(MarketFilterModel model) {
    return TabBar(
      onTap: (tab) {
        _scrollToTargetOffset(true);
      },
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      controller: _tabController,
      labelColor: Colors.blue,
      indicatorWeight: 3,
      indicatorPadding: EdgeInsets.symmetric(horizontal: 10),
      unselectedLabelColor: Colors.grey,
      indicatorColor: Colors.orangeAccent,
      tabs: model.tabs.map((e) => Tab(text: e)).toList(),
    );
  }

  Widget _buildContentView(MarketFilterModel model) {
    List<Widget> tiles = [];
    for (int i = 0; i < model.tabs.length; i++) {
      final title = model.tabs[i];
      final mKey = model.widgetKeys[i];
      tiles.add(SliverToBoxAdapter(
        child: Container(
          key: mKey,
          height: 200,
          width: double.infinity,
          color: Colors.green,
          // color: Color.fromRGBO(Random().nextInt(256), Random().nextInt(256), Random().nextInt(256), 1),
          child: Text('${title}'),
        ),
      ));
    }

    return CustomScrollView(
      key: _contentViewKey,
      physics: _scrollPhysics,
      controller: _scrollController,
      slivers: tiles,
    );
  }

  Widget _buildBottomActionsWidget() {
    return Container(
      height: 60,
      color: Colors.yellow,
    );
  }

/*获取每一块的偏移量*/
  _getOffset() {
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        _calculateAfterLayout();
      }
    });
  }

/*计算列表Item偏移量*/
  void _calculateAfterLayout() {
    var top = RenderBoxUtil.offsetY(context, _contentViewKey);
    final lastedOffset = [];
    final model = Provider.of<MarketFilterModel>(context, listen: false);
    model.widgetKeys.forEach((element) {
      lastedOffset.add(RenderBoxUtil.offsetY(context, element) - top);
    });
    model.widgetHeights = lastedOffset;
    _scrollToTargetOffset(false);
    // print(model.widgetHeights);
  }

  /*滚动到目标位置（在初始化是有可能偏移量错误）*/
  void _scrollToTargetOffset(bool animation) {
    final time = animation ? 250 : 0;
    final model = Provider.of<MarketFilterModel>(context, listen: false);
    final GlobalKey mKey = model.widgetKeys[_tabController.index];
    Scrollable.ensureVisible(mKey.currentContext!,
        duration: Duration(milliseconds: time));
  }
}
