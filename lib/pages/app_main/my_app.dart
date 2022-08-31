import 'dart:async';
import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/app_config.dart';
import 'package:cs2go_app/deeplink/deeplink_stream.dart';
import 'package:cs2go_app/events/reboot_app_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/follow_class_ids_model.dart';
import 'package:cs2go_app/models/follow_market_ids_model.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/provider/themeStore.p.dart';
import 'package:cs2go_app/routes/app_router.dart';
import 'package:cs2go_app/utils/document_title_modifier.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/tool/event_tracker_router_observer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:uni_links/uni_links.dart';

List<SingleChildWidget> providersConfig = [
  ChangeNotifierProvider<CurrentLocale>.value(value: currentLocale),
  ChangeNotifierProvider<SystemMessageProvider>.value(
      value: globalSystemMessageProvider),
  ChangeNotifierProvider<GlobalStore>.value(value: defaultGlobalStore),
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
  const MyApp({Key? key, this.routePath}) : super(key: key);

  final String? routePath;

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  GlobalKey<NavigatorState> _myAppGlobalKey = GlobalKey();

  /// 应用重启的通知
  late final StreamSubscription<RebootAppEvent> _rebootSubscription;
  StreamSubscription<String?>? _linkSubscription;

  @override
  void initState() {
    super.initState();

    if (!kIsWeb) {
      initDeepLinks();
    }

    _rebootSubscription = eventBusUtil.on<RebootAppEvent>((event) async {
      restartApp();
    });

    if (widget.routePath != null) {
      appRouter.pushNamed(widget.routePath!);
    }
  }

  void restartApp() {
    setState(() {
      _myAppGlobalKey = GlobalKey();
    });
  }

  @override
  void dispose() {
    _rebootSubscription.cancel();
    _linkSubscription?.cancel();
    super.dispose();
  }

  Future<void> initDeepLinks() async {
    _linkSubscription = linkStream.listen((link) {
      deepLinkSubject.add(link);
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
            rebuildFactor: (old, data) {
              return old.size.width != data.size.width ||
                  old.size.height != data.size.height;
            },
            builder: (context, child) => MaterialApp.router(
              key: _myAppGlobalKey,
              localeResolutionCallback: (deviceLocale, supportedLocales) {
                return currentLocale.setLocalByLocaleResolutionCallback(
                    deviceLocale, supportedLocales);
              },
              routerDelegate: AutoRouterDelegate(
                appRouter,
                navigatorObservers: () => [
                  EventTrackerRouterObserver(),
                  if (kIsWeb) DocumentTitleModifier(),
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
                final query = MediaQuery.of(context);
                return MediaQuery(
                  // 设置文字大小不随系统设置改变
                  data: query.copyWith(
                    textScaleFactor: 1.0,
                    size: Size(min(750, query.size.width), query.size.height),
                  ),
                  // 全局点击空白处收起键盘
                  child: GestureDetector(
                    onTap: () {
                      context.hideKeyboard();
                    },
                    child: Center(
                      child: Container(
                        constraints: BoxConstraints(maxWidth: 750),
                        child: child,
                      ),
                    ),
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
