import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/deeplink/deeplink_handler.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/events/trade_flow_study_end_event.dart';
import 'package:cs2go_app/firebase/crash.dart';
import 'package:cs2go_app/firebase/firebase_messaging_receiver.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_root.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/todo_list/todo_list_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class RootTabsPage extends StatefulWidget {
  const RootTabsPage({Key? key}) : super(key: key);

  @override
  State<RootTabsPage> createState() => _RootTabsPageState();
}

GlobalKey<NavigatorState> commonGlobalKey = GlobalKey();

class _RootTabsPageState extends State<RootTabsPage>
    with
        UserObserverMixin,
        FirebaseMessagingReceiver,
        WidgetsBindingObserver,
        DeepLinkHandler {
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
        context.read<UserModel>().updateUnreadMessage();
        context.read<UserModel>().updateUnhandleTradeOffer();
      },
    ),
  ];

  TabsRouter? _tabsRouter;

  /// 监听TabBar切换操作
  StreamSubscription<TabBarSelectChangeEvent>? _subscription;

  StreamSubscription<TradeFlowStudyEndEvent>? _stydyEndSubscription;

  /// 生成底部菜单导航
  List<BottomNavigationBarItem> _buildTabBarItems() {
    return _tabBarItems.map<BottomNavigationBarItem>((itemData) {
      return BottomNavigationBarItem(
        icon: itemData.icon.image(height: 18, width: 18),
        // Image.asset(itemData.image, width: 44.sp, height: 44.sp),
        activeIcon: itemData.selectedIcon.image(height: 18, width: 18),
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
    context.read<UserModel>().updateUnreadMessage();
    context.read<UserModel>().updateUnhandleTradeOffer();
  }

  @override
  onUserLogin(LoginData data) async {
    // 新用户执行完引导之后再处理待办列表

    // _stydyEndSubscription?.cancel();
    // _stydyEndSubscription = eventBusUtil.on<TradeFlowStudyEndEvent>((event) {
    //   TodoListManager.instance.getData(context, true);
    // });
    // context.router.push(const SteamInfoPageRoute());
    if (data.regedit?.newAccount == 1) {
      EventTrackerLogin.registerSuccess();
      _stydyEndSubscription?.cancel();
      _stydyEndSubscription = eventBusUtil.on<TradeFlowStudyEndEvent>((event) {
        TodoListManager.instance.getData(context, true);
      });
      context.router.push(const SteamInfoPageRoute());
    } else {
      TodoListManager.instance.getData(context, true);
    }
    EventTrackerLogin.loginSuccess();

    bindCrashUserIdentifier(data.account.id.toString());
    bindCrashUserNickName(data.account.nickname);
    await GlobalStore.refreshPushTokenIfNeeds();
    _updateUserData();
  }

  @override
  onUserLogout() {
    context.read<UserModel>().updateUserRelationData();
    context.read<UserModel>().clearUnreadMessage();
    TodoListManager.instance.clearAllData();
    bindCrashUserIdentifier(null);
    bindCrashUserNickName(null);
  }

  @override
  void initState() {
    super.initState();
    EventTracker.facebookAppEvents.setAdvertiserTracking(enabled: true);
    _subscription = eventBusUtil.on<TabBarSelectChangeEvent>((event) {
      _changeActiveTabByName(event.tab);
    });
    _updateUserData();
    // 页面初始化的时候，添加一个状态的监听者
    WidgetsBinding.instance.addObserver(this);
    Future.delayed(const Duration(milliseconds: 1000)).then((_) async {
      TodoListManager.instance.getData(context, true);
      SystemMessageManager.instance.getData(context, true);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _stydyEndSubscription?.cancel();
    // 页面销毁时，移出监听者
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  //一些状态改变监听方法

  //监听程序进入前后台的状态改变的方法
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
    switch (state) {
      // 进入应用时候不会触发该状态 应用程序处于可见状态，并且可以响应用户的输入事件。它相当于 Android 中Activity的onResume
      case AppLifecycleState.resumed:
        Log.d("应用进入前台======");
        TodoListManager.instance.getData(context, false);
        break;
      // 应用状态处于闲置状态，并且没有用户的输入事件，
      // 注意：这个状态切换到 前后台 会触发，所以流程应该是先冻结窗口，然后停止UI
      case AppLifecycleState.inactive:
        Log.d("应用处于闲置状态，这种状态的应用应该假设他们可能在任何时候暂停 切换到后台会触发======");
        break;
      // 当前页面即将退出
      case AppLifecycleState.detached:
        Log.d("当前页面即将退出======");
        break;
      // 应用程序处于不可见状态
      case AppLifecycleState.paused:
        Log.d("应用处于不可见状态 后台======");
        // 上报应用跳出
        EventTrackerCommon.appTerminate(context);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      key: commonGlobalKey,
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
            _changeActiveTabByIndex(index);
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
