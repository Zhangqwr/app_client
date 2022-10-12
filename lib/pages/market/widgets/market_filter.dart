import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class_item.dart';
import 'package:cs2go_app/pages/market/model/gridview_calculate_size_msg.dart';
import 'package:cs2go_app/pages/market/widgets/filter_result.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/render_box_util.dart';
import 'package:cs2go_app/utils/text_field_util.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MarketFilterWidget extends StatefulWidget {
  const MarketFilterWidget(
      {Key? key,
      required this.filterModel,
      required this.onTap,
      required this.pageName})
      : super(key: key);

  final MarketFilterModel filterModel;
  final GestureTapCallback onTap;
  final PageNameEnum pageName;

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
  final contentPadding = const EdgeInsets.only(left: 16, right: 16);

  // 手指移动的位置
  double _lastMoveY = 0.0;

  // 手指按下的位置
  // double _downY = 0.0;
  // 允许收起键盘（控制滑动收起键盘，防止多次触发）
  bool _allowHiddenKeyboard = false;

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
    _scrollPhysics = const AlwaysScrollableScrollPhysics();

    /// 添加滑动监听
    _scrollController.addListener(_scrollerListener);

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

    // Log.d('${tabIndex}, ${scrollY}');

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

    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            children: <Widget>[
              SizedBox(
                height: 45,
                child: Stack(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildTabBar(model),
                          flex: 1,
                        ),
                        SizedBox(
                          width: 50,
                          child: GestureDetector(
                            child: const Icon(Icons.close),
                            onTap: () {
                              EventTrackerCommonFilter.clickFilterPanelClose(
                                  widget.pageName,
                                  widget.filterModel.selectedItems.length);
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
                        decoration: const BoxDecoration(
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
                decoration: BoxDecoration(
                    color: AppColors.fromHex("#000000", alpha: 0.15)),
              ),
              // 已选中标签列表
              FilterResult(
                filterModel: model,
                onResetMethod: () {},
                pageName: widget.pageName,
                byFilterResult: false,
                onClickFilterResultClick: (FilterSelectedItem itemModel) {},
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
      labelStyle: const TextStyle(fontSize: 15),
      unselectedLabelStyle: const TextStyle(fontSize: 15),
      isScrollable: true,
      controller: _tabController,
      labelColor: AppColors.primaryYellow,
      indicatorWeight: 2,
      indicatorPadding: const EdgeInsets.symmetric(horizontal: 10),
      unselectedLabelColor: AppColors.fromHex("#64696E"),
      indicatorColor: AppColors.primaryYellow,
      tabs: model.tabs
          .map((sectionItem) => Tab(text: sectionItem.title))
          .toList(),
    );
  }

  /*
  中间内容视图
  */
  Widget _buildContentView(MarketFilterModel model) {
    // 初始化错误，展示错误界面
    if (model.initSuc == false) {
      return showPlaceholderError(
          context: context,
          onTap: () {
            model.initData();
          });
    }
    // 视图列表
    List<Widget> tiles = [];
    // 输入框对应的工具列表
    List<KeyboardActionsItem> actions = [];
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
        for (var sectionItem in subClassList) {
          // 添加纵向分组标题
          tiles.add(SliverToBoxAdapter(
            child: _sideSectionTitle(sectionItem),
          ));

          // Log.d(sectionItem.title);
          // Log.d(sectionItem.priceConfig);

          // 添加纵向分组内容
          // 价格组件
          if (sectionItem.priceConfig == true) {
            tiles.add(SliverToBoxAdapter(
              child: _sidePriceItem(actions),
            ));
          }
          // 磨损区间组件
          else if (sectionItem.exteriorValueConfig == true) {
            tiles.add(SliverToBoxAdapter(
              child: _sideExteriorValuePriceItem(actions),
            ));
          }
          // 渐变区间组件
          else if (sectionItem.fadePhaseValueConfig == true) {
            tiles.add(SliverToBoxAdapter(
              child: _sideFadePhaseValuePriceItem(actions),
            ));
          }
          // 图案模板组件
          else if (sectionItem.paintSpeedConfig == true) {
            tiles.add(SliverToBoxAdapter(
              child: _sidePaintSeedPriceItem(actions),
            ));
          }
          // 普通点击选择的组件
          else {
            tiles.add(SliverToBoxAdapter(
              child: _sideSectionItems(sectionItem),
            ));
          }
        }
      }
    }

    return Container(
      child: Listener(
        onPointerDown: (PointerDownEvent event) {
          // _downY = event.position.distance;
          _lastMoveY = event.position.distance;
          _allowHiddenKeyboard = true;
        },
        onPointerMove: (PointerMoveEvent event) {
          // 手指移动距离
          var position = event.position.distance;
          // 判断距离差
          var distance = position - _lastMoveY;
          // var pos = position - _downY;
          if (distance > 0) {
            // 向下移动
          } else {
            // 向上移动
          }
          _lastMoveY = position;

          // 只要滑动，就收起键盘
          if (_allowHiddenKeyboard && distance != 0) {
            widget.filterModel.endEditing();
            _allowHiddenKeyboard = false;
          }
        },
        child: KeyboardActions(
          config: KeyboardActionsConfig(
              defaultDoneWidget: Container(
                child: Text(S.current.complete),
              ),
              actions: actions),
          child: CustomScrollView(
            key: _contentViewKey,
            physics: _scrollPhysics,
            controller: _scrollController,
            slivers: tiles,
          ),
        ),
      ),
    );
  }

  /// 分组每行的标题
  Widget _sideSectionTitle(GoodsFilterSectionClassItem item) {
    final showArrow = item.list != null && item.list!.length > 3;
    const sectionTitleHeight = 40.0;
    return SizedBox(
      height: sectionTitleHeight,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              SizedBox(
                width: contentPadding.left,
              ),
              Text(
                item.title,
                style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.color333,
                    fontWeight: FontWeight.w500),
              ),
              Expanded(
                child: CustomGestureDetector(
                  onTap: () {
                    if (showArrow) {
                      widget.filterModel.changeSectionOpenState(item);
                    }
                  },
                ),
              )
            ],
          ),
          Positioned(
              width: 12,
              right: contentPadding.right,
              top: 0,
              bottom: 0,
              child: showArrow
                  ? (IgnorePointer(
                      ignoring: true, // 忽略点击事件
                      child: item.selected == true
                          ? IconFont(IconNames.icon_a_putaway, color: "#C8CDD2")
                          : IconFont(IconNames.icon_open, color: "#C8CDD2"),
                    ))
                  : IgnorePointer(
                      ignoring: true, // 忽略点击事件
                      child: Container()))
        ],
      ),
    );
  }

  /// 分组每行的子项
  Widget _sideSectionItems(GoodsFilterSectionClassItem item) {
    if (item.list == null || item.list!.isEmpty) {
      return Container();
    }

    // 展示的标签数量
    var showCount = item.list!.length;
    if (item.selected != true && showCount > 3) {
      showCount = 3;
    }

    final gridSizeMsg = GridViewCalculateSizeMsg(3, 5, 5, 1.0,
        EdgeInsets.fromLTRB(contentPadding.left, 0, contentPadding.right, 0));
    double itemWidth = (MediaQuery.of(context).size.width -
            gridSizeMsg.padding.left -
            gridSizeMsg.padding.right -
            (gridSizeMsg.crossAxisSpacing * (gridSizeMsg.crossAxisCount - 1))) /
        gridSizeMsg.crossAxisCount;

    const itemHeight = 30.0;
    const itemIconHeight = itemHeight;
    itemWidth = itemWidth.truncateToDouble();

    return Padding(
      padding: gridSizeMsg.padding,
      child: Wrap(
        runSpacing: gridSizeMsg.mainAxisSpacing,
        spacing: gridSizeMsg.crossAxisSpacing,
        alignment: WrapAlignment.start, //模式
        children: item.list!
            .sublist(0, showCount)
            .map((model) => GestureDetector(
                  onTap: () {
                    widget.filterModel.changeItemSelected(model);
                  },
                  child: Container(
                      padding: const EdgeInsets.only(left: 5, right: 5),
                      width: itemWidth,
                      height: itemHeight,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: model.selected == true
                                ? Colors.transparent
                                : Colors.transparent),
                        borderRadius: BorderRadius.circular(2),
                        color: model.selected == true
                            ? AppColors.primaryYellowBg
                            : AppColors.colorF5,
                      ),
                      child: Row(
                        children: [
                          if (model.icon.isNotEmpty)
                            NetImage(
                              width: itemIconHeight,
                              height: itemIconHeight,
                              url: model.icon,
                              fit: BoxFit.contain,
                            ),
                          Expanded(
                            child: Text(
                              model.title,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 11,
                                  color: model.selected == true
                                      ? AppColors.primaryYellow
                                      : AppColors.color666),
                            ),
                          )
                        ],
                      )),
                ))
            .toList(),
      ),
    );
  }

  /// 价格区间
  Widget _sidePriceItem(List<KeyboardActionsItem> actions) {
    actions
        .add(KeyboardActionsItem(focusNode: widget.filterModel.minFocusNode));
    actions
        .add(KeyboardActionsItem(focusNode: widget.filterModel.maxFocusNode));
    return Container(
      padding: EdgeInsets.fromLTRB(
          contentPadding.left, 10, contentPadding.right, 10),
      alignment: Alignment.centerRight,
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
                flex: 1,
                child: _sideTextItem(
                  widget.filterModel.minPriceEditingController,
                  S.of(context).hintTextInputMinPrice,
                  min: '0',
                  max: '999999.00',
                  keepEmptyValue: true,
                  focusNode: widget.filterModel.minFocusNode,
                  keyboardTypeCustom: CustomTextFieldDefines.inputTypeDecimals,
                  inputFormatters:
                      CustomTextFieldDefines.inputFormatterIntegerAndDecimals,
                )),
            Gaps.hGap10,
            Container(
              height: 1,
              width: 10,
              color: AppColors.fromHex('#D8D8D8'),
            ),
            Gaps.hGap10,
            Expanded(
                flex: 1,
                child: _sideTextItem(
                  widget.filterModel.maxPriceEditingController,
                  S.of(context).hintTextInputMaxPrice,
                  min: '0',
                  max: '999999.00',
                  keepEmptyValue: true,
                  focusNode: widget.filterModel.maxFocusNode,
                  keyboardTypeCustom: CustomTextFieldDefines.inputTypeDecimals,
                  inputFormatters:
                      CustomTextFieldDefines.inputFormatterIntegerAndDecimals,
                )),
          ],
        ),
      ),
    );
  }

  /// 渐变区间
  Widget _sideFadePhaseValuePriceItem(List<KeyboardActionsItem> actions) {
    actions.add(KeyboardActionsItem(
        focusNode: widget.filterModel.minFadePhaseValueFocusNode));
    actions.add(KeyboardActionsItem(
        focusNode: widget.filterModel.maxFadePhaseValueFocusNode));
    return Container(
      padding: EdgeInsets.fromLTRB(
          contentPadding.left, 10, contentPadding.right, 10),
      alignment: Alignment.centerRight,
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
                flex: 1,
                child: _sideTextItem(
                  widget.filterModel.minFadePhaseValueEditingController,
                  "0",
                  min: '0',
                  max: '100',
                  keepEmptyValue: true,
                  focusNode: widget.filterModel.minFadePhaseValueFocusNode,
                  keyboardTypeCustom: CustomTextFieldDefines.inputTypeNumber,
                  inputFormatters:
                      CustomTextFieldDefines.inputFormatterIntegerAndDecimals,
                )),
            Gaps.hGap10,
            Container(
              height: 1,
              width: 10,
              color: AppColors.fromHex('#D8D8D8'),
            ),
            Gaps.hGap10,
            Expanded(
                flex: 1,
                child: _sideTextItem(
                  widget.filterModel.maxFadePhaseValueEditingController,
                  "100",
                  min: '0',
                  max: '100',
                  keepEmptyValue: true,
                  focusNode: widget.filterModel.maxFadePhaseValueFocusNode,
                  keyboardTypeCustom: CustomTextFieldDefines.inputTypeNumber,
                  inputFormatters:
                      CustomTextFieldDefines.inputFormatterIntegerAndDecimals,
                )),
          ],
        ),
      ),
    );
  }

  /// 磨损区间
  Widget _sideExteriorValuePriceItem(List<KeyboardActionsItem> actions) {
    actions.add(KeyboardActionsItem(
        focusNode: widget.filterModel.minExteriorValueFocusNode));
    actions.add(KeyboardActionsItem(
        focusNode: widget.filterModel.maxExteriorValueFocusNode));
    return Container(
      padding: EdgeInsets.fromLTRB(
          contentPadding.left, 10, contentPadding.right, 10),
      alignment: Alignment.centerRight,
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
                flex: 1,
                child: _sideTextItem(
                  widget.filterModel.minExteriorValueEditingController,
                  "0.0",
                  min: '0',
                  max: '1.0',
                  keepEmptyValue: true,
                  focusNode: widget.filterModel.minExteriorValueFocusNode,
                  keyboardTypeCustom: CustomTextFieldDefines.inputTypeDecimals,
                  inputFormatters:
                      CustomTextFieldDefines.inputFormatterIntegerAndDecimals,
                )),
            Gaps.hGap10,
            Container(
              height: 1,
              width: 10,
              color: AppColors.fromHex('#D8D8D8'),
            ),
            Gaps.hGap10,
            Expanded(
                flex: 1,
                child: _sideTextItem(
                  widget.filterModel.maxExteriorValueEditingController,
                  "1.0",
                  min: '0',
                  max: '1.0',
                  keepEmptyValue: true,
                  focusNode: widget.filterModel.maxExteriorValueFocusNode,
                  keyboardTypeCustom: CustomTextFieldDefines.inputTypeDecimals,
                  inputFormatters:
                      CustomTextFieldDefines.inputFormatterIntegerAndDecimals,
                )),
          ],
        ),
      ),
    );
  }

  /// 图案模板
  Widget _sidePaintSeedPriceItem(List<KeyboardActionsItem> actions) {
    actions.add(
        KeyboardActionsItem(focusNode: widget.filterModel.paintSeedFocusNode));
    return Container(
      padding: EdgeInsets.fromLTRB(
          contentPadding.left, 10, contentPadding.right, 10),
      alignment: Alignment.centerRight,
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
                flex: 1,
                child: _sideTextItem(
                    widget.filterModel.paintSeedEditingController,
                    S.of(context).hintTextInputTemplateNumber,
                    min: '0',
                    max: '1000',
                    keepEmptyValue: true,
                    focusNode: widget.filterModel.paintSeedFocusNode,
                    keyboardTypeCustom:
                        CustomTextFieldDefines.inputTypeNumber)),
          ],
        ),
      ),
    );
  }

  Widget _sideTextItem(
      TextEditingController textEditingController, String hintText,
      {required String min,
      required String max,
      required bool keepEmptyValue,
      FocusNode? focusNode,
      TextInputType? keyboardTypeCustom,
      List<TextInputFormatter>? inputFormatters}) {
    return Container(
      alignment: Alignment.center,
      height: 30,
      width: 125,
      decoration: BoxDecoration(
        color: AppColors.colorF5,
        borderRadius: BorderRadius.circular(2),
      ),
      child: PriceTextField(
        min: min,
        max: max,
        keepEmptyValue: keepEmptyValue,
        focusNode: focusNode,
        editingController: textEditingController,
        builder: (BuildContext context,
            TextEditingController? editingController,
            TextInputType keyboardType,
            List<TextInputFormatter> inputFormatters,
            FocusNode focusNode) {
          return TextField(
            focusNode: focusNode,
            controller: textEditingController,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
            keyboardType: keyboardTypeCustom,
            inputFormatters: inputFormatters,
            maxLength: 8,
            decoration: InputDecoration(
                contentPadding: const EdgeInsets.only(left: 0, top: 0),
                counterText: '',
                hintText: hintText,
                hintStyle: TextStyle(
                    color: AppColors.fromHex("#ACAFB1"), fontSize: 11),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                )),
          );
        },
      ),
    );
  }

  /*
  底部操作按钮视图
  */
  Widget _buildBottomActionsWidget() {
    return Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        height: 50,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: BtnCustomWidget(
                title: S.of(context).commonBtnTitleReset,
                backgroundColor: const Color(0xFFF5F5F5),
                titleColor: AppColors.color333,
                onPressed: () {
                  EventTrackerCommonFilter.clickFilterPanelReset(
                      widget.pageName,
                      widget.filterModel.selectedItems.length,
                      false);
                  _resetData();
                },
              ),
            ),
            Gaps.hGap10,
            Expanded(
              flex: 2,
              child: BtnCustomWidget(
                title: S.of(context).commonBtnTitleConfirm,
                titleColor: AppColors.colorFFF,
                onPressed: () {
                  _clickSure();
                },
              ),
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

  /*
  获取每一块的偏移量
  */
  _getOffset() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _calculateAfterLayout();
        _scrollToTargetOffset(false);
      }
    });
  }

  /*
  计算列表Item偏移量
  */
  void _calculateAfterLayout() {
    var top = RenderBoxUtil.offsetY(context, _contentViewKey);
    final List<double> lastedOffset = [];
    // Log.d(11111);
    // Log.d(widget.filterModel.widgetKeys);
    for (var element in widget.filterModel.widgetKeys) {
      lastedOffset.add(RenderBoxUtil.offsetY(context, element) - top);
    }

    // 如果此时滚动位置不在头部，那么整个列表滑动识别都会产生相对误差，因此需要将第一个Item偏移量恢复到0
    final firstOffset = lastedOffset.first;
    widget.filterModel.widgetHeights =
        lastedOffset.map((e) => e - firstOffset).toList();
  }

  /*
  滚动到目标位置（在初始化是有可能偏移量错误）
  */
  void _scrollToTargetOffset(bool animation) {
    final time = animation ? 250 : 0;
    final GlobalKey mKey = widget.filterModel.widgetKeys[_tabController.index];
    Scrollable.ensureVisible(mKey.currentContext!,
        duration: Duration(milliseconds: time));
  }
}
