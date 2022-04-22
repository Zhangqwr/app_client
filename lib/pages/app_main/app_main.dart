import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/home/home.dart';
import 'package:cs2go_app/pages/market/shopping_mall.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:app_links/app_links.dart';

typedef TabBarItemWillAppear = Function();

/// TabBar页面类型，用于响应切换
enum TabBarItemType {
  home,
  market,
  stock,
  mine,
  demo,
}

class _TabBarData {
  final String title;
  final String? image;
  final String? selectedImage;
  final AssetGenImage icon;
  final AssetGenImage selectedIcon;
  final Widget body;
  final bool requireLogin;
  final TabBarItemWillAppear? willAppear;
  final TabBarItemType itemType;

  _TabBarData(
      {required this.title,
      this.image,
      this.selectedImage,
      required this.icon,
      required this.selectedIcon,
      this.requireLogin = false,
      this.willAppear,
      required this.itemType,
      required this.body});
}

class AppMain extends StatefulWidget {
  /// 初始化显示的索引。默认0
  final int initIndex;

  const AppMain({
    Key? key,
    this.initIndex = 0,
  }) : super(key: key);

  @override
  _AppMainState createState() => _AppMainState();
}

class _AppMainState extends State<AppMain> {
  // @override
  // bool get wantKeepAlive => true;

  // app主页底部bar
  late final List<_TabBarData> appBottomBar = [
    _TabBarData(
        title: '首页',
        icon: Assets.images.tabBar.tabbarHomeNormal,
        selectedIcon: Assets.images.tabBar.tabbarHomeSelected,
        itemType: TabBarItemType.home,
        body: const HomePage()),
    _TabBarData(
        title: '商城',
        icon: Assets.images.tabBar.tabbarMarketNormal,
        selectedIcon: Assets.images.tabBar.tabbarMarketSelected,
        itemType: TabBarItemType.market,
        body: const ShoppingMall()),
    // _TabBarData(
    //     title: '组件',
    //     icon: Assets.images.tabBar.tabbarMarketNormal,
    //     selectedIcon: Assets.images.tabBar.tabbarMarketSelected,
    //     itemType: TabBarItemType.demo,
    //     body: const DemoPage()),
    _TabBarData(
      title: '库存',
      icon: Assets.images.tabBar.tabbarStockNormal,
      selectedIcon: Assets.images.tabBar.tabbarStockSelected,
      itemType: TabBarItemType.stock,
      body: const StocksManagerPage(
        asRootPage: true,
      ),
      requireLogin: true,
    ),
    _TabBarData(
      title: '我的',
      icon: Assets.images.tabBar.tabbarMineNormal,
      selectedIcon: Assets.images.tabBar.tabbarMineSelected,
      itemType: TabBarItemType.mine,
      body: const Myself(),
      willAppear: () {
        context.read<UserModel>().refreshUserInfo();
        context.read<UserModel>().updateUserRelationData();
      },
    ),
  ];

  // 当前选中的TabBar序号
  int currentIndex = 0;

  // 首页TabBar相关的分页控制器
  final tabBarPageController = PageController(initialPage: 0);

  /// 监听TabBar切换操作
  late final StreamSubscription<TabBarSelectChangeEvent> changeStream;

  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  @override
  void initState() {
    super.initState();

    changeStream = eventBusUtil.on((event) async {
      changeByType(event.itemType);
    });
    // TODO: 需要获取用户登录状态、如果登录了更新用户信息、更新关注单品列表、收藏分类列表等、有没有需要提醒的事项
    Provider.of<UserModel>(context, listen: false).updateUserRelationData();
    initDeepLinks();
  }

  @override
  void dispose() {
    super.dispose();
    _linkSubscription?.cancel();
    changeStream.cancel();
  }

  Future<void> initDeepLinks() async {
    _appLinks = AppLinks();

    // Check initial link if app was in cold state (terminated)
    final appLink = await _appLinks.getInitialAppLink();
    if (appLink != null) {
      print('getInitialAppLink: $appLink');
      // NavigatorUtils.push(
      //   context,
      //   LevelDetailsRoute(
      //     marketHashName: item.base.marketHashName.toString(),
      //   ),
      // );
    }

    // Handle link when app is in warm state (front or background)
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      print('onAppLink: $uri');
    });
  }

  /// 根据菜单类型改变需要选中的Tab
  void changeByType(TabBarItemType type) {
    int? shouldSelectedIndex;
    for (int i = 0; i < appBottomBar.length; i++) {
      final item = appBottomBar[i];
      if (item.itemType == type) {
        shouldSelectedIndex = i;
        break;
      }
    }
    if (shouldSelectedIndex != null) {
      onTap(shouldSelectedIndex);
    }
  }

  /*
  TabBar 按钮点击回调
   */
  void onTap(int index) {
    final item = appBottomBar[index];

    /// 需要登陆的但没有登陆，去登陆
    if (item.requireLogin && !UserModel.isLogin()) {
      final loginRoute = LoginRoute(onResult: ({Account? user}) {
        if (user != null) {
          context.router.pop();

          /// 跳转目标页
          Future.delayed(
            const Duration(milliseconds: 250),
            () => handleSelectedIndex(index),
          );
        }
      });
      context.router.push(loginRoute);
      return;
    }

    handleSelectedIndex(index);
  }

  /// 真实的跳转到某个选项
  void handleSelectedIndex(int index) {
    currentIndex = index;
    final item = appBottomBar[index];
    if (item.willAppear != null) {
      item.willAppear!();
    }

    /// 跳转目标页
    setState(() {
      tabBarPageController.jumpToPage(index);
    });
  }

  /// PageController切换回调，更新TabBar选中状态，pageView支持滑动时才有效
  void onPageChanged(int index) {}

  @override
  Widget build(BuildContext context) {
    return Consumer2<GlobalStore, UserModel>(
      builder: (context, globalStore, currentUser, child) {
        return ColorFiltered(
          colorFilter: ColorFilter.mode(
            globalStore.getGrayTheme
                ? const Color(0xff757575)
                : Colors.transparent,
            BlendMode.color,
          ),
          child: Scaffold(
            body: PageView(
              controller: tabBarPageController,
              onPageChanged: onPageChanged,
              children: bodyWidget(),
              physics: const NeverScrollableScrollPhysics(), // 禁止滑动
            ),

            // 底部栏
            bottomNavigationBar: Container(
              color: Colors.transparent,
              child: ClipRRect(
                clipBehavior: Clip.hardEdge,
                child: Container(
                  color: Colors.transparent,
                  child: BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    currentIndex: currentIndex,
                    // 当前页
                    elevation: 5.0,
                    selectedFontSize: 12,
                    // 选中的字体大小 TODO: 自适应
                    unselectedFontSize: 12,
                    // 未选中的字体大小
                    selectedItemColor: AppColors.selectedText,
                    unselectedItemColor: AppColors.unselectedText,
                    onTap: onTap,
                    items: _generateBottomBars(), // 底部菜单导航
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// tab视图内容区域
  List<Widget> bodyWidget() {
    try {
      return appBottomBar.map((itemData) => itemData.body).toList();
    } catch (e) {
      throw Exception('appBottomBar变量缺少body参数，errorMsg:$e');
    }
  }

  String parseTabBarItemTitle(TabBarItemType type) {
    String title = '';
    switch (type) {
      case TabBarItemType.home:
        title = S.of(context).tabBarItemHome;
        break;
      case TabBarItemType.market:
        title = S.of(context).tabBarItemMarket;
        break;
      case TabBarItemType.stock:
        title = S.of(context).tabBarItemStock;
        break;
      case TabBarItemType.mine:
        title = S.of(context).tabBarItemMine;
        break;
      case TabBarItemType.demo:
        title = S.of(context).tabBarItemDemo;
        break;
    }
    return title;
  }

  /// 生成底部菜单导航
  List<BottomNavigationBarItem> _generateBottomBars() {
    try {
      return appBottomBar.map<BottomNavigationBarItem>((itemData) {
        return BottomNavigationBarItem(
          icon: Image(
            width: 18,
            height: 18,
            image: itemData.icon,
          ),
          // Image.asset(itemData.image, width: 44.sp, height: 44.sp),
          activeIcon: Image(
            width: 18,
            height: 18,
            image: itemData.selectedIcon,
          ),
          // Image.asset(itemData.selectedImage, width: 44.sp, height: 44.sp),
          // label: itemData.title,
          label: parseTabBarItemTitle(itemData.itemType),
          backgroundColor: AppColors.barBackground,
        );
      }).toList();
    } catch (e) {
      throw Exception('appBottomBar数据缺少参数、或字段类型不匹配, errorMsg:$e');
    }
  }
}
