import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/events/login_process_done_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/tmp_login_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_browser.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

/// 登陆流程处理回调。若user有值，则代表登陆成功
typedef LoginProgressHandler = void Function({Account? user});

class Login extends StatefulWidget {
  /// 该页面在登陆完成后是否可以自己pop出去。默认true.
  final bool autoPop;
  final LoginProgressHandler? onResult;

  const Login({
    Key? key,
    this.onResult,
    this.autoPop = true,
  }) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final double baseTextSize = 32.sp; // 输入框文字
  final double _slaSize = 22.sp; // 协议文字大小
  StreamSubscription<LoginProcessSuccessfulEvent>? _subscription;

  @override
  void initState() {
    super.initState();

    _subscription = eventBusUtil.on<LoginProcessSuccessfulEvent>((event) {
      if (widget.autoPop) {
        _pop();
      }
      if (widget.onResult != null) {
        widget.onResult!(user: event.user.account);
      }
      eventBusUtil.emit(LoginEvent(event.user));
    });
  }

  /// 将登陆及其后续页面全部pop
  _pop() {
    // final router = context.router;
    // final topRoute = context.topRoute;
    // final data = context.routeData;
    // final parent = context.routeData.parent;
    // 1. 先将该页面push的全部pop
    context.router.popUntil((route) {
      Log.d('XXXXX - $route,  ${route.settings}');
      if (route.settings is MaterialPageX<dynamic>) {
        final pageX = route.settings as MaterialPageX<dynamic>;
        return pageX.routeData.path == RouteName.login;
      }
      return false;
    });
    // 2. pop本页面
    context.router.pop();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 底部背景
          Container(
              decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: Assets.images.loginBg,
              fit: BoxFit.cover,
            ),
          )),
          // 功能区
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  // 顶部导航
                  Container(
                    color: Colors.transparent,
                    height: navBarHeight(context),
                    child: AppBar(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      leading: IconButton(
                        icon: const Icon(Icons.clear, color: Colors.black),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 168.h,
                  ),
                  Center(
                    child: Image(
                      image: Assets.images.loginLogo,
                      fit: BoxFit.cover,
                      width: 300.w,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  // 临时登录入口
                  if (Env.envConfig.appMode == "debug")
                    TmpLoginWidget(
                      onResult: widget.onResult,
                      userModel: context.read<UserModel>(),
                    ),

                  Expanded(child: Container()),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 70.w, vertical: 15),
                    child: BtnCustomWidget(
                        title: S.current.loginBySteam,
                        titleColor: AppColors.colorFFF,
                        titleSize: 14,
                        minHeight: 40,
                        onPressed: () async {
                          // 开始登录操作
                          EventTrackerLogin.clickLoginBtn();
                          // String title = Uri.encodeComponent("CS2GO");
                          // NavigatorUtils.push(
                          //   context,
                          //   SteamWebViewPageRoute(
                          //       title: title,
                          //       url: SteamLink.login,
                          //       token: null,
                          //       initialCookies: null),
                          // );
                          context.router
                              .pushNamed(BrowserRouteNames.steamLogin);
                        }),
                  ),
                  _buildAgreementWidget(),
                  SizedBox(
                    height: 140.h,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*
  创建底部协议组件
   */
  Widget _buildAgreementWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 70.w),
      child: RichText(
        textAlign: TextAlign.start,
        text: TextSpan(
          style: TextStyle(
            color: AppColors.color666,
            fontSize: _slaSize,
          ),
          children: [
            TextSpan(text: S.current.agreementTips),
            TextSpan(
              text: S.current.privacyAgreement,
              style:
                  TextStyle(fontSize: _slaSize, color: AppColors.primaryYellow),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  EventTrackerLogin.clickAgreementUrl('privacy_agreement');
                  String title =
                      Uri.encodeComponent(S.current.privacyAgreement);
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/privacy_agreement');
                  NavigatorUtils.push(
                      context,
                      SteamWebViewPageRoute(
                          title: title,
                          url: url,
                          token: null,
                          initialCookies: SteamUtils.getSteamCookies()));
                },
            ),
            TextSpan(text: S.current.and),
            TextSpan(
              text: S.current.userAgreement,
              style:
                  TextStyle(fontSize: _slaSize, color: AppColors.primaryYellow),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  EventTrackerLogin.clickAgreementUrl('user_agreement');
                  String title = Uri.encodeComponent(S.current.userAgreement);
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/user_agreement');
                  NavigatorUtils.push(
                      context,
                      SteamWebViewPageRoute(
                          title: title,
                          url: url,
                          token: null,
                          initialCookies: SteamUtils.getSteamCookies()));
                },
            ),
            TextSpan(text: S.current.include),
            TextSpan(
              text: S.current.cookieClause,
              style:
                  TextStyle(fontSize: _slaSize, color: AppColors.primaryYellow),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  EventTrackerLogin.clickAgreementUrl('cookie_clause');
                  String title = Uri.encodeComponent(S.current.cookieClause);
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/privacy_agreement');
                  NavigatorUtils.push(
                      context,
                      SteamWebViewPageRoute(
                          title: title,
                          url: url,
                          token: null,
                          initialCookies: SteamUtils.getSteamCookies()));
                },
            ),
          ],
        ),
      ),
    );
  }
}
