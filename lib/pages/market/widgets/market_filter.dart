import 'dart:math';

import 'package:app_client/constants/gaps.dart';
import 'package:app_client/pages/market/model/filterSectionItem.dart';
import 'package:app_client/provider/market_filter_model.dart';
import 'package:app_client/utils/renderBoxUtil.dart';
import 'package:app_client/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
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

  /// 最低价
  TextEditingController _minPriceEditingController = TextEditingController();

  /// 最高价
  TextEditingController _maxPriceEditingController = TextEditingController();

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
        color: Colors.white,
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Container(
                height: 45,
                child: Stack(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildTabBar(model),
                          flex: 1,
                        ),
                        Container(
                          width: 60,
                          child: GestureDetector(
                            child: Icon(Icons.close),
                            onTap: () {
                              _closeSelf();
                            },
                          ),
                        ),
                      ],
                    ),
                    // _initTabItem(),
                    Positioned(
                      width: 20,
                      right: 60,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xB3FFFFFF),
                              Colors.white,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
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
      tabs: model.tabs
          .map((sectionItem) => Tab(text: sectionItem.title))
          .toList(),
    );
  }

  /*中间内容视图*/
  Widget _buildContentView(MarketFilterModel model) {
    List<Widget> tiles = [];
    for (int i = 0; i < model.tabs.length; i++) {
      final sectionItem = model.tabs[i];
      final mKey = model.widgetKeys[i];
      tiles.add(SliverToBoxAdapter(
        child: _sideSectionTitle(sectionItem, mKey),
      ));
      if (sectionItem.priceConfig) {
        tiles.add(SliverToBoxAdapter(
          child: _sidePriceItem(),
        ));
      } else {
        tiles.add(_sideSectionItems(sectionItem));
      }
    }

    return Container(
      padding: EdgeInsets.only(left: 16, right: 16),
      child: CustomScrollView(
        key: _contentViewKey,
        physics: _scrollPhysics,
        controller: _scrollController,
        slivers: tiles,
      ),
    );
  }

  /// 分组每行的标题
  Widget _sideSectionTitle(FilterSectionItemModel item, Key mKey) {
    final modelProvider =
        Provider.of<MarketFilterModel>(context, listen: false);
    final showArrow = item.lists != null && item.lists!.length > 0;
    final sectionTitleHeight = 40.0;
    return Container(
      key: mKey,
      height: sectionTitleHeight,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                child: Text(
                  item.subTitle != null ? item.subTitle! : item.title!,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              showArrow
                  ? Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          modelProvider.changeSectionOpenState(item);
                        },
                        // child: Container(
                        //   // color: Colors.green,
                        //   height: sectionTitleHeight,
                        // ),
                      ),
                    )
                  : Container()
            ],
          ),
          Positioned(
              width: 30,
              right: 0,
              top: 0,
              bottom: 0,
              child: showArrow
                  ? (IgnorePointer(
                      ignoring: true, // 忽略点击事件
                      child: item.selected == false
                          ? Icon(Icons.arrow_drop_down)
                          : Icon(Icons.arrow_drop_up),
                    ))
                  : Container())
        ],
      ),
    );
  }

  /// 分组每行的子项
  Widget _sideSectionItems(FilterSectionItemModel item) {
    if (item.lists == null || !item.selected) {
      return SliverToBoxAdapter(child: Container());
    }
    final itemHeight = 30.0;
    final itemIconHeight = itemHeight - 5;
    final modelProvider =
        Provider.of<MarketFilterModel>(context, listen: false);
    return SliverMasonryGrid.count(
      childCount: item.lists!.length,
      crossAxisCount: 3,
      //条目个数
      mainAxisSpacing: 5,
      //主轴间距
      crossAxisSpacing: 5,
      //交叉轴间距
      itemBuilder: (context, index) {
        final model = item.lists![index];
        return GestureDetector(
          onTap: () {
            modelProvider.changeItemSelected(model);
          },
          child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              height: itemHeight,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(
                    color: model.selected ? Colors.orange : Colors.grey),
                borderRadius: BorderRadius.circular(4),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  NetImage(
                    width: itemIconHeight,
                    height: itemIconHeight,
                    url: 'https://via.placeholder.com/160x90',
                    fit: BoxFit.cover,
                    fontSize: 12,
                  ),
                  Expanded(
                    child: Text(
                      '${model.name}',
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  )
                ],
              )),
        );
      },
    );
  }

  /// 侧滑价格
  Widget _sidePriceItem() {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
      alignment: Alignment.centerRight,
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
                flex: 1,
                child: _sideTextItem(this._minPriceEditingController, "最低价")),
            Gaps.hGap10,
            Container(
              height: 1,
              width: 10,
              color: Colors.black,
            ),
            Gaps.hGap10,
            Expanded(
                flex: 1,
                child: _sideTextItem(this._maxPriceEditingController, "最高价")),
          ],
        ),
      ),
    );
  }

  Widget _sideTextItem(
      TextEditingController textEditingController, String hintText) {
    return Container(
      alignment: Alignment.center,
      height: 30,
      width: 125,
      decoration: BoxDecoration(
        color: Color.fromRGBO(240, 240, 240, 1),
        borderRadius: BorderRadius.circular(40),
      ),
      child: TextField(
        controller: textEditingController,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12),
        keyboardType: TextInputType.number,
        maxLength: 8,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0, top: 0),
            counterText: '',
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.black38,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            )),
      ),
    );
  }

  /*底部操作按钮视图*/
  Widget _buildBottomActionsWidget() {
    return Container(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
        height: 60,
        color: Colors.yellow,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () {
                  _resetData();
                },
                child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                    ),
                    child: Text(
                      "重置",
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    )),
              ),
            ),
            Gaps.hGap10,
            Expanded(
              flex: 1,
              child: GestureDetector(
                  onTap: () {
                    _clickSure();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      // border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.orange,
                    ),
                    child: Text(
                      "确定",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  )),
            )
          ],
        ));
  }

  /// 重置
  void _resetData() {
    final modelProvider =
        Provider.of<MarketFilterModel>(context, listen: false);
    modelProvider.resetAllSelected();
  }

  /// 确定
  void _clickSure() {
    // 1、同步配置
    // 2、关闭页面
    _closeSelf();
  }

  void _closeSelf() {
    Navigator.pop(context);
  }

/*获取每一块的偏移量*/
  _getOffset() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _calculateAfterLayout();
        _scrollToTargetOffset(false);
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

    // 如果此时滚动位置不在头部，那么整个列表滑动识别都会产生相对误差，因此需要将第一个Item偏移量恢复到0
    final firstOffset = lastedOffset.first;
    model.widgetHeights = lastedOffset.map((e) => e - firstOffset).toList();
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
