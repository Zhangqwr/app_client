import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_root.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class RootTabsPage extends StatefulWidget {
  const RootTabsPage({Key? key}) : super(key: key);

  @override
  State<RootTabsPage> createState() => _RootTabsPageState();
}

class _RootTabsPageState extends State<RootTabsPage> with UserObserverMixin {
  late final _tabBarItems = [
    _TabBarItemData(
      title: S.current.tabBarItemHome,
      icon: Assets.images.tabBar.tabbarHomeNormal,
      selectedIcon: Assets.images.tabBar.tabbarHomeSelected,
    ),
    _TabBarItemData(
      title: S.current.tabBarItemMarket,
      icon: Assets.images.tabBar.tabbarMarketNormal,
      selectedIcon: Assets.images.tabBar.tabbarMarketSelected,
    ),
    _TabBarItemData(
      title: S.current.tabBarItemStock,
      icon: Assets.images.tabBar.tabbarStockNormal,
      selectedIcon: Assets.images.tabBar.tabbarStockSelected,
      requireLogin: true,
    ),
    _TabBarItemData(
      title: S.current.tabBarItemMine,
      icon: Assets.images.tabBar.tabbarMineNormal,
      selectedIcon: Assets.images.tabBar.tabbarMineSelected,
      willAppear: () {
        context.read<UserModel>().refreshUserInfo();
        context.read<UserModel>().updateUserRelationData();
      },
    ),
  ];

  TabsRouter? _tabsRouter;

  /// 监听TabBar切换操作
  StreamSubscription<TabBarSelectChangeEvent>? _subscription;

  /// 生成底部菜单导航
  List<BottomNavigationBarItem> _buildTabBarItems() {
    return _tabBarItems.map<BottomNavigationBarItem>((itemData) {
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
        label: itemData.title,
        backgroundColor: AppColors.barBackground,
      );
    }).toList();
  }

  _changeActiveTabByName(String name) {
    if (_tabsRouter == null) {
      return;
    }
    final index = rootTabRoutes.indexWhere((element) => element.path == name);
    if (index >= 0) {
      _changeActiveTabByIndex(index);
    }
  }

  _changeActiveTabByIndex(int index) {
    if (_tabsRouter == null) {
      return;
    }

    final data = _tabBarItems[index];
    if (data.requireLogin && UserModel.isLogin() == false) {
      final loginRoute = LoginRoute(onResult: ({Account? user}) {
        if (user != null) {
          /// 跳转目标页
          Future.delayed(
            const Duration(milliseconds: 250),
            () {
              _activeTabAtIndex(index);
            },
          );
        }
      });
      context.router.push(loginRoute);
      return;
    }
    _activeTabAtIndex(index);
  }

  _activeTabAtIndex(int index) {
    final data = _tabBarItems[index];
    data.willAppear?.call();
    _tabsRouter!.setActiveIndex(index);
  }

  _updateUserData() {
    // TODO: 需要获取用户登录状态、如果登录了更新用户信息、更新关注单品列表、收藏分类列表等、有没有需要提醒的事项
    context.read<UserModel>().updateUserRelationData();
  }

  @override
  onUserLogin(LoginData data) {
    if (data.regedit?.newAccount == 1) {
      context.router.push(const SteamInfoPageRoute());
    }
  }

  @override
  void initState() {
    super.initState();
    _subscription = eventBusUtil.on<TabBarSelectChangeEvent>((event) {
      _changeActiveTabByName(event.tab);
    });
    _updateUserData();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      homeIndex: 0,
      routes: [
        const HomePageRoute(),
        const ShoppingMallRoute(),
        StocksManagerPageRoute(asRootPage: true),
        const MyselfRoute(),
      ],
      builder:
          (BuildContext context, Widget child, Animation<double> animation) {
        return child;
      },
      bottomNavigationBuilder: (context, tabsRouter) {
        _tabsRouter = tabsRouter;
        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          elevation: 5.0,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedItemColor: AppColors.selectedText,
          unselectedItemColor: AppColors.unselectedText,
          currentIndex: tabsRouter.activeIndex,
          onTap: (index) {
            final data = _tabBarItems[index];
            if (data.requireLogin && UserModel.isLogin() == false) {
              final loginRoute = LoginRoute(onResult: ({Account? user}) {
                if (user != null) {
                  context.router.pop();

                  /// 跳转目标页
                  Future.delayed(
                    const Duration(milliseconds: 250),
                    () {
                      _activeTabAtIndex(index);
                    },
                  );
                }
              });
              context.router.push(loginRoute);
              return;
            }
            _activeTabAtIndex(index);
          },
          items: _buildTabBarItems(),
        );
      },
    );
  }
}

typedef TabBarItemWillAppear = Function();

class _TabBarItemData {
  final String title;
  final AssetGenImage icon;
  final AssetGenImage selectedIcon;
  final bool requireLogin;
  final TabBarItemWillAppear? willAppear;

  _TabBarItemData(
      {required this.title,
      required this.icon,
      required this.selectedIcon,
      this.requireLogin = false,
      this.willAppear});
}
