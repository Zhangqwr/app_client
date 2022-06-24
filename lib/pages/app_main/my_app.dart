import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/app_config.dart';
import 'package:cs2go_app/events/reboot_app_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/follow_class_ids_model.dart';
import 'package:cs2go_app/models/follow_market_ids_model.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/provider/themeStore.p.dart';
import 'package:cs2go_app/routes/app_router.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker_router_observer.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

List<SingleChildWidget> providersConfig = [
  ChangeNotifierProvider<CurrentLocale>.value(value: currentLocale),
  ChangeNotifierProvider<GlobalStore>.value(value: GlobalStore()),
  ChangeNotifierProvider<UserModel>.value(value: defaultUserModel),
  ChangeNotifierProvider<ThemeStore>.value(value: ThemeStore()),
  ChangeNotifierProvider<BuyPayModel>.value(value: BuyPayModel()),
  ChangeNotifierProvider<FollowMarketIdsModel>.value(
      value: overallFollowMarketIdsModel),
  ChangeNotifierProvider<FollowClassIdsModel>.value(
      value: overallFollowClassIdsModel),

  // 用于商城页面筛选组件
  // ChangeNotifierProvider<MarketFilterModel>.value(value: MarketFilterModel()),
];

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  GlobalKey<NavigatorState> globalKey = GlobalKey();

  /// 应用重启的通知
  late final StreamSubscription<RebootAppEvent> _rebootSubscription;

  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  @override
  void initState() {
    super.initState();

    initDeepLinks();

    _rebootSubscription = eventBusUtil.on<RebootAppEvent>((event) async {
      restartApp();
    });
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        Log.d('getInitialMessage: ${message.data}');
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      Log.d('onMessage: ${message.data}');
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      Log.d('onMessageOpenedApp: ${message.data}');
    });
  }

  void restartApp() {
    setState(() {
      globalKey = GlobalKey();
    });
  }

  @override
  void dispose() {
    _rebootSubscription.cancel();
    _linkSubscription?.cancel();
    super.dispose();
  }

  Future<void> initDeepLinks() async {
    _appLinks = AppLinks();

    // Check initial link if app was in cold state (terminated)
    final appLink = await _appLinks.getInitialAppLink();
    if (appLink != null) {
      Log.d('getInitialAppLink: $appLink');
      // NavigatorUtils.push(
      //   context,
      //   AccessoryCategoryDetailPageRoute(
      //     marketHashName: item.base.marketHashName.toString(),
      //   ),
      // );
    }

    // Handle link when app is in warm state (front or background)
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      Log.d('onAppLink: $uri');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providersConfig,
      child: Consumer3<GlobalStore, CurrentLocale, ThemeStore>(
        builder: (context, globalStore, currentLocale, currentTheme, child) {
          // 屏幕适配
          return ScreenUtilInit(
            designSize: AppConfig.screenSize,
            builder: (context, child) => MaterialApp.router(
              key: globalKey,
              localeResolutionCallback: (deviceLocale, supportedLocales) {
                return currentLocale.setLocalByLocaleResolutionCallback(
                    deviceLocale, supportedLocales);
              },
              routerDelegate: AutoRouterDelegate(
                appRouter,
                navigatorObservers: () => [
                  EventTrackerRouterObserver(),
                ],
              ),
              routeInformationProvider: appRouter.routeInfoProvider(),
              routeInformationParser: appRouter.defaultRouteParser(),
              showPerformanceOverlay: false,
              localizationsDelegates: const [
                S.delegate,
                RefreshLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              // 当前设置的语言
              locale: currentLocale.value,
              // 项目所支持的所有语言
              supportedLocales: CurrentLocale.customSupportedLocales,
              theme: currentTheme.themeData,
              debugShowCheckedModeBanner: false,
              builder: (context, child) {
                return MediaQuery(
                  // 设置文字大小不随系统设置改变
                  data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                  // 全局点击空白处收起键盘
                  child: GestureDetector(
                    onTap: () {
                      context.hideKeyboard();
                    },
                    child: child,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
