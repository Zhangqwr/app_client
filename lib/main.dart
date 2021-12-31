import 'package:app_client/provider/current_locale.dart';
import 'package:app_client/provider/themeStore.p.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_client/provider/global.p.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/routes/routers.dart';
import 'package:app_client/routes/routers.gr.dart';
import 'package:app_client/utils/handle_error_utils.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:sp_util/sp_util.dart';
import 'package:app_client/generated/l10n.dart';

import 'constants/app_config.dart';
import 'models/view_model/user_model.dart';
import 'provider/global.p.dart';

Future<void> appSetupInit() async {
  await SpUtil.getInstance();
  WidgetsFlutterBinding.ensureInitialized();
}

// 是否开发环境
bool get isInDebugMode {
  return false; // false 开始上传 sentry
}

List<SingleChildWidget> providersConfig = [
  ChangeNotifierProvider<CurrentLocale>.value(value: CurrentLocale()),
  ChangeNotifierProvider<GlobalStore>.value(value: GlobalStore()),
  ChangeNotifierProvider<UserModel>.value(value: UserModel()),
  ChangeNotifierProvider<ThemeStore>.value(value: ThemeStore())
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
  final _appRouter = AppRouter(authGuard: AuthGuard());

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

  @override
  Widget build(BuildContext context) {
    appSetupInit();
    return Consumer3<GlobalStore, CurrentLocale, ThemeStore>(
      builder: (context, globalStore, currentLocale, currentTheme, child) {
        // 屏幕适配
        return ScreenUtilInit(
          designSize: AppConfig.screenSize,
          builder: () => MaterialApp.router(
            routerDelegate: _appRouter.delegate(),
            routeInformationParser: _appRouter.defaultRouteParser(),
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
}
