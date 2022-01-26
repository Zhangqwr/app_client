import 'dart:math';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/gridview_calculate_size_msg.dart';
import 'package:cs2go_app/pages/market/shopping_mall.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/widgets/filter_result.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/utils/load_local_json_file.dart';
import 'package:cs2go_app/utils/renderBoxUtil.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

class MarketFilterWidget extends StatefulWidget {
  const MarketFilterWidget(
      {Key? key, required this.filterModel, required this.onTap})
      : super(key: key);

  final MarketFilterModel filterModel;
  final GestureTapCallback onTap;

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
  final contentPadding = EdgeInsets.only(left: 16, right: 16);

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
    var scrollY = _scrollController.position.pixels;

    // 默认最后一个，然后从第一个比对，比对不上就代表是最后一个。
    var tabIndex = widget.filterModel.widgetHeights.length - 1;
    for (int i = 0; i < widget.filterModel.widgetHeights.length; i++) {
      final currentItemOffset = widget.filterModel.widgetHeights[i];
      if (scrollY < currentItemOffset) {
        tabIndex = i - 1;
        break;
      }
    }
    tabIndex = tabIndex < 0 ? 0 : tabIndex;

    // print('${tabIndex}, ${scrollY}');

    widget.filterModel.setTabIndex(tabIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Widget buildFollowMarket(
      BuildContext context, MarketFilterModel model, Widget? child) {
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
                        width: 50,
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
                    right: 50,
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
            // 分割线
            Container(
              height: 1,
              decoration:
                  BoxDecoration(color: Colours.ADColor("#000000", alpha: 0.15)),
            ),
            // 已选中标签列表
            // _buildHadSelectedView(model),
            FilterResult(
              filterModel: model,
              onResetMethod: () {
                model.resetAllSelected();
              },
              onClickFilterResultClick: (GoodsFilterSectionItem itemModel) {
                model.changeItemSelected(itemModel);
              },
            ),
            // 纵向滑动列表
            Expanded(
              child: _buildContentView(model),
              flex: 1,
            ),
            _buildBottomActionsWidget()
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<MarketFilterModel>(
      builder: buildFollowMarket,
      model: widget.filterModel,
      onModelReady: (model) {},
      autoDispose: true,
      child: buildFollowMarket(context, widget.filterModel, null),
    );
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

  // 创建顶部横向滑动分类标签栏
  Widget _buildTabBar(MarketFilterModel model) {
    return TabBar(
      onTap: (tab) {
        _scrollToTargetOffset(true);
      },
      labelStyle: TextStyle(fontSize: 15),
      unselectedLabelStyle: TextStyle(fontSize: 15),
      isScrollable: true,
      controller: _tabController,
      labelColor: AppColors.primaryYellow,
      indicatorWeight: 2,
      indicatorPadding: EdgeInsets.symmetric(horizontal: 10),
      unselectedLabelColor: Colours.ADColor("#64696E"),
      indicatorColor: AppColors.primaryYellow,
      tabs: model.tabs
          .map((sectionItem) => Tab(text: sectionItem.title))
          .toList(),
    );
  }

  // 创建已选中标签列表
  Widget _buildHadSelectedView(MarketFilterModel model) {
    if (model.selectedItems.length > 0) {
      return Container(
        height: 45,
        child: Stack(
          children: [
            _initFilterTabItem(model),
            Positioned(
              width: 20,
              right: 50,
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
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 50,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  print('点击筛选按钮');
                  setState(() {
                    model.resetAllSelected();
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '重置',
                      style: TextStyle(
                          color: Colours.ADColor("#737478"), fontSize: 11),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  /// 初始化筛选器的每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initFilterTabItem(MarketFilterModel model) {
    return Container(
        margin: EdgeInsets.only(right: 50),
        child: MasonryGridView.count(
          padding: EdgeInsets.fromLTRB(16, 0, 20, 0),
          itemCount: model.selectedItems.length,
          scrollDirection: Axis.horizontal,
          crossAxisCount: 1,
          mainAxisSpacing: 5,
          crossAxisSpacing: 2,
          //交叉轴间距
          itemBuilder: (context, index) {
            final itemModel = model.selectedItems[index];
            return GestureDetector(
              onTap: () {
                model.changeItemSelected(itemModel);
              },
              child: Container(
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    border: Border.all(
                      color: Colours.ADColor("#757575"),
                      width: 0.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${itemModel.title}',
                        style: TextStyle(color: Colours.ADColor("#14181C")),
                      ),
                      Gaps.hGap5,
                      IconFont(
                        IconNames.icon_close,
                        size: 9,
                      )
                    ],
                  )),
            );
          },
        ));
  }

  /*中间内容视图*/
  Widget _buildContentView(MarketFilterModel model) {
    List<Widget> tiles = [];
    for (int i = 0; i < model.tabs.length; i++) {
      final classItem = model.tabs[i];
      final mKey = model.widgetKeys[i];
      // 添加定位标识
      tiles.add(SliverToBoxAdapter(
        child: Container(
          height: 0,
          key: mKey,
        ),
      ));

      if (classItem.list != null) {
        final subClassList = classItem.list!;
        subClassList.forEach((sectionItem) {
          // 添加纵向分组标题
          tiles.add(SliverToBoxAdapter(
            child: _sideSectionTitle(sectionItem),
          ));

          // print(sectionItem.title);
          // print(sectionItem.priceConfig);

          // 添加纵向分组内容
          if (sectionItem.priceConfig) {
            tiles.add(SliverToBoxAdapter(
              child: _sidePriceItem(),
            ));
          } else {
            tiles.add(SliverToBoxAdapter(
              child: _sideSectionItems(sectionItem),
            ));
          }
        });
      }
    }

    return Container(
      padding: contentPadding,
      child: CustomScrollView(
        key: _contentViewKey,
        physics: _scrollPhysics,
        controller: _scrollController,
        slivers: tiles,
      ),
    );
  }

  /// 分组每行的标题
  Widget _sideSectionTitle(GoodsFilterSectionClassItem item) {
    final showArrow = item.list != null && item.list!.length > 3;
    final sectionTitleHeight = 40.0;
    return Container(
      height: sectionTitleHeight,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                child: Text(
                  item.title,
                  style: TextStyle(
                      fontSize: 12,
                      color: Colours.ADColor("#8C9196"),
                      fontWeight: FontWeight.w500),
                ),
              ),
              showArrow
                  ? Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          widget.filterModel.changeSectionOpenState(item);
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
              width: 12,
              right: 0,
              top: 0,
              bottom: 0,
              child: showArrow
                  ? (IgnorePointer(
                      ignoring: true, // 忽略点击事件
                      child: item.selected == false
                          ? IconFont(IconNames.icon_drop_down, color: "#C8CDD2")
                          : IconFont(IconNames.icon_a_putaway,
                              color: "#C8CDD2"),
                    ))
                  : Container())
        ],
      ),
    );
  }

  /// 分组每行的子项
  Widget _sideSectionItems(GoodsFilterSectionClassItem item) {
    if (item.list == null || item.list!.length == 0) {
      return Container();
    }

    // 展示的标签数量
    var showCount = item.list!.length;
    if (!item.selected && showCount > 3) {
      showCount = 3;
    }

    final gridSizeMsg =
        GridViewCalculateSizeMsg(3, 5, 5, 1.0, EdgeInsets.fromLTRB(0, 0, 0, 0));
    final double itemWidth = (MediaQuery.of(context).size.width -
            gridSizeMsg.padding.left -
            gridSizeMsg.padding.right -
            contentPadding.left -
            contentPadding.right -
            (gridSizeMsg.crossAxisSpacing * (gridSizeMsg.crossAxisCount - 1))) /
        gridSizeMsg.crossAxisCount;

    final itemHeight = 30.0;
    final itemIconHeight = itemHeight;

    return Padding(
      padding: gridSizeMsg.padding,
      child: Wrap(
        runSpacing: gridSizeMsg.mainAxisSpacing,
        spacing: gridSizeMsg.crossAxisSpacing,
        alignment: WrapAlignment.start, //模式
        children: item.list!.sublist(0, showCount)
            .map((model) => GestureDetector(
                  onTap: () {
                    widget.filterModel.changeItemSelected(model);
                  },
                  child: Container(
                      padding: EdgeInsets.only(left: 5, right: 5),
                      width: itemWidth,
                      height: itemHeight,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: model.selected
                                ? Colours.ADColor("#14181C")
                                : Colors.transparent),
                        borderRadius: BorderRadius.circular(2),
                        color: Colours.ADColor("#F3F4F4"),
                      ),
                      child: Row(
                        children: [
                          if (model.icon.length > 0)
                          NetImage(
                            width: itemIconHeight,
                            height: itemIconHeight,
                            url: model.icon,
                            fit: BoxFit.contain,
                            fontSize: 12,
                          ),
                          Expanded(
                            child: Text(
                              '${model.title}',
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 11,
                                  color: model.selected
                                      ? Colours.ADColor("#14181C")
                                      : Colours.ADColor("#676C71")),
                            ),
                          )
                        ],
                      )),
                ))
            .toList(),
      ),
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
                child: _sideTextItem(
                    widget.filterModel.minPriceEditingController, "最低价",
                    focusNode: widget.filterModel.minFocusNode)),
            Gaps.hGap10,
            Container(
              height: 1,
              width: 10,
              color: Colors.black,
            ),
            Gaps.hGap10,
            Expanded(
                flex: 1,
                child: _sideTextItem(
                    widget.filterModel.maxPriceEditingController, "最高价",
                    focusNode: widget.filterModel.maxFocusNode)),
          ],
        ),
      ),
    );
  }

  Widget _sideTextItem(
      TextEditingController textEditingController, String hintText,
      {FocusNode? focusNode}) {
    return Container(
      alignment: Alignment.center,
      height: 30,
      width: 125,
      decoration: BoxDecoration(
        color: Colours.ADColor("#F3F4F4"),
        borderRadius: BorderRadius.circular(2),
      ),
      child: TextField(
        focusNode: focusNode,
        controller: textEditingController,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12),
        keyboardType: TextInputType.number,
        maxLength: 8,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0, top: 0),
            counterText: '',
            hintText: hintText,
            hintStyle:
                TextStyle(color: Colours.ADColor("#676C71"), fontSize: 11),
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
        height: 50,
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
                      border: Border.all(color: Colours.ADColor("#979797")),
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                    ),
                    child: Text(
                      "重置",
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colours.ADColor("#979797")),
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
                      color: AppColors.primaryYellow,
                      // color: Colors.red
                    ),
                    child: Text(
                      "确定",
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colours.ADColor("#181723")),
                    ),
                  )),
            )
          ],
        ));
  }

  /// 重置
  void _resetData() {
    widget.filterModel.resetAllSelected();
  }

  /// 确定
  void _clickSure() {
    // 1、同步配置
    // 2、关闭页面
    _closeSelf();
  }

  void _closeSelf() {
    Navigator.pop(context);
    widget.onTap();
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
    widget.filterModel.widgetKeys.forEach((element) {
      lastedOffset.add(RenderBoxUtil.offsetY(context, element) - top);
    });

    // 如果此时滚动位置不在头部，那么整个列表滑动识别都会产生相对误差，因此需要将第一个Item偏移量恢复到0
    final firstOffset = lastedOffset.first;
    widget.filterModel.widgetHeights =
        lastedOffset.map((e) => e - firstOffset).toList();
  }

  /*滚动到目标位置（在初始化是有可能偏移量错误）*/
  void _scrollToTargetOffset(bool animation) {
    final time = animation ? 250 : 0;
    final GlobalKey mKey = widget.filterModel.widgetKeys[_tabController.index];
    Scrollable.ensureVisible(mKey.currentContext!,
        duration: Duration(milliseconds: time));
  }
}
