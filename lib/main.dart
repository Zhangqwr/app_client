import 'dart:async';
import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:cs2go_app/events/reboot_app_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/pages/myself/follow_class.dart';
import 'package:cs2go_app/pages/myself/follow_market.dart';
import 'package:cs2go_app/pages/myself/sell_ing.dart';
import 'package:cs2go_app/pages/myself/sell_log.dart';
import 'package:cs2go_app/pages/myself/sell_sending.dart';
import 'package:cs2go_app/pages/myself/wanting.dart';
import 'package:cs2go_app/pages/want/want_launch.dart';
import 'package:cs2go_app/pages/want/want_log.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/provider/themeStore.p.dart';
import 'package:cs2go_app/routes/app_router.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:sp_util/sp_util.dart';
import 'package:system_proxy/system_proxy.dart';

import 'constants/app_config.dart';
import 'models/view_model/user_model.dart';
import 'provider/global.p.dart';

class MyCookie {
  static String? _cookiePath;

  static Future<String> get cookiePath async {
    if (_cookiePath == null) {
      Directory appDocDir = await getApplicationDocumentsDirectory();
      _cookiePath = appDocDir.path;
    }
    return _cookiePath!;
  }

  static PersistCookieJar? _cookieJar;

  static Future<PersistCookieJar> get cookieJar async {
    if (_cookieJar == null) {
      String path = await cookiePath;
      _cookieJar = PersistCookieJar(storage: FileStorage(path));
    }
    return _cookieJar!;
  }
}

late Interceptor cookieManager;
late PersistCookieJar persistCookieJar;

Future<void> appSetupInit() async {
  await SpUtil.getInstance();
  WidgetsFlutterBinding.ensureInitialized();
  persistCookieJar = await MyCookie.cookieJar;
  cookieManager = CookieManager(persistCookieJar);
  Map<String, String>? proxy = await SystemProxy.getProxySettings();
  if (proxy != null && proxy['host'] != null && proxy['port'] != null) {
    HttpOverrides.global = ProxyHttpOverrides(proxy['host']!, proxy['port']!);
  }
}

// 是否开发环境
bool get isInDebugMode {
  return false; // false 开始上传 sentry
}

// 使用系统代理
class ProxyHttpOverrides extends HttpOverrides {
  final String _port;
  final String _host;

  ProxyHttpOverrides(this._host, this._port);

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      // set proxy
      ..findProxy = (uri) {
        return "PROXY $_host:$_port;";
      };
  }
}

CurrentLocale currentLocale = CurrentLocale();
// 全局的收藏品类信息，切换用户等时候需要刷新相关信息
FollowClassIdsModel overallFollowClassIdsModel = FollowClassIdsModel();
// 全局的关注单品信息，切换用户等时候需要刷新相关信息
FollowMarketIdsModel overallFollowMarketIdsModel = FollowMarketIdsModel();

List<SingleChildWidget> providersConfig = [
  ChangeNotifierProvider<CurrentLocale>.value(value: currentLocale),
  ChangeNotifierProvider<GlobalStore>.value(value: GlobalStore()),
  ChangeNotifierProvider<UserModel>.value(value: defaultUserModel),
  ChangeNotifierProvider<ThemeStore>.value(value: ThemeStore()),
  ChangeNotifierProvider<BuyPayModel>.value(value: BuyPayModel()),
  ChangeNotifierProvider<WantLaunchModel>.value(value: WantLaunchModel()),
  ChangeNotifierProvider<WantLogModel>.value(value: WantLogModel()),
  ChangeNotifierProvider<WantingModel>.value(value: WantingModel()),
  ChangeNotifierProvider<SellLogModel>.value(value: SellLogModel()),
  ChangeNotifierProvider<SellingModel>.value(value: SellingModel()),
  ChangeNotifierProvider<SellSendingModel>.value(value: SellSendingModel()),
  ChangeNotifierProvider<FollowMarketIdsModel>.value(
      value: overallFollowMarketIdsModel),
  ChangeNotifierProvider<FollowClassIdsModel>.value(
      value: overallFollowClassIdsModel),

  // 用于商城页面筛选组件
  // ChangeNotifierProvider<MarketFilterModel>.value(value: MarketFilterModel()),
];

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 项目启动，需要执行的异步方法
  // 获取默认的语言设置
  Future<void> initIntlSetting = currentLocale.initDefaultSetting();
  // 初始化配置
  Future<void> initCommonConfig = appSetupInit();

  // 等待所有异步方法执行完毕，正常初始化页面
  Future.wait([initIntlSetting, initCommonConfig]).then((value) {
    // handleError(runApp(MultiProvider(
    //   providers: providersConfig,
    //   child: MyApp(),
    // )));
    runApp(MultiProvider(
      providers: providersConfig,
      child: const MyApp(),
    ));
  });

  if (Platform.isAndroid) {
    SystemUiOverlayStyle style = const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark);
    SystemChrome.setSystemUIOverlayStyle(style);
  }
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  GlobalKey<NavigatorState> globalKey = GlobalKey();

  /// 应用重启的通知
  late final StreamSubscription<RebootAppEvent> _rebootSubscription;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _rebootSubscription = eventBusUtil.on((event) async {
      restartApp();
    });
  }

  void restartApp() {
    setState(() {
      globalKey = GlobalKey();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _rebootSubscription.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<GlobalStore, CurrentLocale, ThemeStore>(
      builder: (context, globalStore, currentLocale, currentTheme, child) {
        // 屏幕适配
        return ScreenUtilInit(
          designSize: AppConfig.screenSize,
          builder: () => MaterialApp.router(
            key: globalKey,
            localeResolutionCallback: (deviceLocale, supportedLocales) {
              currentLocale.setLocalByLocaleResolutionCallback(
                  deviceLocale, supportedLocales);
              return deviceLocale;
            },
            routerDelegate: appRouter.delegate(),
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
            supportedLocales: S.delegate.supportedLocales,
            theme: currentTheme.themeData,
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              ScreenUtil.setContext(context);
              return MediaQuery(
                // 设置文字大小不随系统设置改变
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                // 全局点击空白处收起键盘
                child: GestureDetector(
                  onTap: () {
                    hideKeyboard(context);
                  },
                  child: child,
                ),
              );
            },
          ),
        );
      },
    );
  }

  // 收起键盘
  void hideKeyboard(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    FocusNode? primaryFocus = FocusManager.instance.primaryFocus;
    if (!currentFocus.hasPrimaryFocus &&
        currentFocus.focusedChild != null &&
        primaryFocus != null) {
      primaryFocus.unfocus();
    }
  }
}
