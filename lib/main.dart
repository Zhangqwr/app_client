import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guard/models/view_model/otp_model.dart';
import 'package:guard/models/view_model/trade_offer_model.dart';
import 'package:guard/pages/AppMain/AppMain.dart';
import 'package:guard/provider/global.p.dart';
import 'package:guard/routes/routeName.dart';
import 'package:guard/routes/routers.dart';
import 'package:guard/routes/routers.gr.dart';
import 'package:guard/utils/handle_error_utils.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'constants/app_config.dart';
import 'models/view_model/user_model.dart';
import 'provider/global.p.dart';
import 'package:flutter/cupertino.dart';
import 'package:sp_util/sp_util.dart';

Future<void> appSetupInit() async {
  await SpUtil.getInstance();
  WidgetsFlutterBinding.ensureInitialized();
}

// 是否开发环境
bool get isInDebugMode {
  return false; // false 开始上传 sentry
}


List<SingleChildWidget> providersConfig = [
  ChangeNotifierProvider<GlobalStore>.value(value: GlobalStore()),
  ChangeNotifierProvider<UserModel>.value(value: UserModel()),
  ChangeNotifierProvider<OtpModel>.value(value: OtpModel()),
  ChangeNotifierProvider<TradeOfferModel>.value(value: TradeOfferModel()),
];

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  handleError(runApp(MultiProvider(
    providers: providersConfig,
    child: MyApp(),
  )));
}

class MyApp extends StatelessWidget {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  MyApp({Key? key}) : super(key: key);

  MaterialApp _materialApp() {

    final _appRouter = AppRouter(authGuard: AuthGuard());

    return MaterialApp.router(
      routerDelegate: _appRouter.delegate(),
      routeInformationParser: _appRouter.defaultRouteParser(),
      routeInformationProvider: PlatformRouteInformationProvider(
        initialRouteInformation: RouteInformation(
          location: RouteName.appMain,
        ),
      ),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.deepPurple,
        accentColor: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      showPerformanceOverlay: false,
      locale: const Locale('zh', 'CH'),
      localizationsDelegates: const [
        RefreshLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('zh', 'CH'),
        Locale('en', 'US'),
      ],
      debugShowCheckedModeBanner: false,

      // initialRoute: RouteName.splashPage,
      // home: SplashPage(),
      //initialRoute: RouteName.appMain,
      // home: AppMain(),
      // onGenerateRoute: _appRouter.onNavigate,
      // navigatorKey: navigatorKey,
      // onUnknownRoute: (_) {
      //   return MaterialPageRoute<void>(
      //     builder: (BuildContext context) => AppMain(),
      //   );
      // },
      // navigatorObservers: <NavigatorObserver>[Application.navigatorObserver],
    );
  }

  ScreenUtilInit _screenUtilInit() {
    return ScreenUtilInit(
      designSize: AppConfig.screenSize,
      builder: () => _materialApp(),
    );
  }

  @override
  Widget build(BuildContext context) {
    appSetupInit();
    return Consumer<GlobalStore>(
      builder: (context, globalStore, child) {
        return _screenUtilInit();
      },
    );
  }
}
