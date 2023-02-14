import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/routes/routes_root.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/small_horn.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 商城首页自定义头部视图
class ShoppingMallHeader extends SliverPersistentHeaderDelegate {
  final double? collapsedHeight;
  final double? expandedHeight;
  final double? paddingTop;
  final Widget? child;
  final String? title;
  final PreferredSizeWidget? bottom;
  final double searchBarHeight;
  final double smallHornHeight;

  // 用于处理leading Icon的位置
  final double _iconLeftMargin = Dimens.screenPadding;
  final double _iconOtherMargin = 10;
  final TextEditingController _controller = TextEditingController.fromValue(
      TextEditingValue(
          // 设置内容
          text: "",
          // 保持光标在最后
          selection: TextSelection.fromPosition(const TextPosition(
              affinity: TextAffinity.downstream, offset: 0))));

  ShoppingMallHeader(
      {required this.searchBarHeight,
      required this.smallHornHeight,
      this.collapsedHeight,
      this.expandedHeight,
      this.paddingTop,
      this.child,
      this.title,
      this.bottom});

  @override
  // TODO: implement maxExtent
  double get maxExtent => expandedHeight!;

  @override
  // TODO: implement minExtent
  double get minExtent => collapsedHeight! + paddingTop!;

  double get bottomHeight => bottom?.preferredSize.height ?? 0.0;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    // TODO: implement shouldRebuild
    return true;
  }

  // 搜索框纵向最大偏移量（到这个偏移量，需要收缩到最小）
  double searchVerticalMaxOffset = 30.0;

  // 搜索框右侧最大偏移量
  double get searchMaxOffsetR {
    return 80;
  }

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    // 计算搜索框顶部距离
    var searchTop = MediaQuery.of(context).padding.top;
    if (shrinkOffset < searchBarHeight) {
      searchTop += (searchBarHeight - shrinkOffset);
    }
    // 计算搜索框右边距离
    var searchOffsetR = 0.0;
    if (shrinkOffset >= searchVerticalMaxOffset) {
      searchOffsetR = searchMaxOffsetR;
    } else {
      searchOffsetR =
          searchMaxOffsetR * (shrinkOffset / searchVerticalMaxOffset);
    }
    // 计算主题内容显示高度
    var contentHeight = 0.0;

    contentHeight = maxExtent - minExtent + (bottomHeight - searchBarHeight);
    // 搜索框已经放到AppBar的位置
    if (shrinkOffset >= searchBarHeight) {
      contentHeight -= (shrinkOffset - searchBarHeight);
    }
    final smallHornData = globalSystemMessageProvider.smallHornMarket;
    return Container(
      decoration: const BoxDecoration(color: AppColors.mainBackground),
      height: maxExtent,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // 整体渐变背景
          getHomePageBackground(),
          // AppBar
          Positioned(
            child: Consumer<UserModel>(builder: (context, model, child) {
              return _buildAppBar(context, model, shrinkOffset);
            }),
          ),
          // 搜索框
          Positioned(
            child: _searchWidget(context),
            top: searchTop,
            left: 0,
            right: searchOffsetR,
          ),
          // 头部快捷入口（如此复杂是避免遮挡AppBar）
          if (child != null)
            Positioned(
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: bottomHeight,
                    child: Column(
                      children: [
                        if (smallHornData != null && smallHornHeight > 0)
                          Container(
                            height: smallHornHeight,
                            child: SmallHorn(
                              text: smallHornData.title,
                              textColor: smallHornData.titleColor,
                              backGroundColor: smallHornData.backgroundColor,
                              padding: EdgeInsets.only(
                                  left: Dimens.screenPadding,
                                  right: Dimens.screenPadding,
                                  top: 5,
                                  bottom: 12),
                              onTap: () {
                                globalSystemMessageProvider
                                    .updateSmallHornMarket(null);
                              },
                            ),
                          ),
                        Container(
                          child: child!,
                          decoration: BoxDecoration(
                              color: AppColors.mainBackground,
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(16.customFit))),
                        )
                      ],
                    ),
                  )
                ],
              ),
              bottom: 0,
              left: 0,
              right: 0,
              height: contentHeight,
            ),
        ],
      ),
    );
  }

  // 创建搜索框
  Widget _searchWidget(BuildContext context) {
    return SearchWidget(
      showBorder: true,
      searchHeight: searchBarHeight,
      controller: _controller,
      onEditingClick: (value) {
        NavigatorUtils.push(context, SearchIndexPageRoute());
      },
    );
  }

  // 创建AppBar
  AppBar _buildAppBar(
      BuildContext context, UserModel model, double shrinkOffset) {
    // 最大偏移量（达到这个值，头像、名称隐藏）
    double maxOffset = searchBarHeight;
    double opacity = (maxOffset - shrinkOffset) / maxOffset;
    if (opacity < 0) opacity = 0;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      // foregroundColor: Colors.black,
      title: Opacity(opacity: opacity, child: Text(S.of(context).weaponMall)),
      centerTitle: true,
      leadingWidth:
          navBarHeight(context) + (_iconLeftMargin - _iconOtherMargin),
      leading: Opacity(
        opacity: opacity,
        child: GestureDetector(
          child: Container(
            padding: EdgeInsets.only(
                left: _iconLeftMargin,
                right: _iconOtherMargin,
                top: _iconOtherMargin,
                bottom: _iconOtherMargin),
            child: ClipOval(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.fromHex('#FFFFFF', alpha: 0.5),
                ),
                padding: const EdgeInsets.all(0.5),
                child: ClipOval(
                  child: NetImage(
                    fit: BoxFit.cover,
                    placeholder: Assets.images.my.defaultAvatar.toImageProvider,
                    url: model.avatar,
                  ),
                ),
              ),
            ),
          ),
          onTap: () {
            if (UserModel.isLogin()) {
              eventBusUtil
                  .emit(TabBarSelectChangeEvent(RootTabRoutesName.myselfTab));
            } else {
              NavigatorUtils.pushNamed(context, LoginRouteNames.login);
            }
          },
        ),
      ),
      actions: <Widget>[
        buildAppBarActionBtnOffer(context),
        // buildAppBarActionBtnMessage(context),
        BtnNavBarGameChange(
          superContext: context,
        ),
      ],
      bottom: bottom,
    );
  }
}
