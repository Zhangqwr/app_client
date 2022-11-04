import 'dart:async';
import 'dart:html';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/constants/agreement.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/events/login_process_done_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/login/tmp_login_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_browser.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/url_query/query.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/foundation.dart';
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

  StreamSubscription<MessageEvent>? _loginCallbackubscription;

  @override
  void initState() {
    super.initState();

    /// 监听登陆回调页面的消息
    window.addEventListener("message", _onWindowEvent, false);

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
    try {
      // 1. 先将该页面push的全部pop
      context.router.popUntil((route) {
        if (route.settings is MaterialPageX<dynamic>) {
          final pageX = route.settings as MaterialPageX<dynamic>;
          return pageX.routeData.path == RouteName.login;
        }
        return false;
      });
      // 2. pop本页面
      context.router.pop();
    } catch (_) {
      context.router.replaceAll([RootTabsPageRoute()]);
    }
  }

  _onWindowEvent(event) async {
    final data = event.data;
    if (!(data is String) || !data.contains("LOGIN_SUCCESS")) {
      return;
    }
    try {
      context.showLoading();

      /// 成功的情况，刷新用户信息。若刷新失败，认为登陆失败
      Account? account = await defaultUserModel.refreshUserInfoWithNotLogin();
      context.hideLoading();
      if (account == null) {
        await MyCookie.removeAuthorizationCookie();
        toastInfo("${S.current.fail} ${S.current.pleaseRetry}");
        return;
      }

      eventBusUtil.emit(
        LoginProcessSuccessfulEvent(
          user: LoginData(
            account: account,
            isNewUser: data.contains("new_user=1"),
          ),
        ),
      );
    } catch (_) {}
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _loginCallbackubscription?.cancel();
    window.removeEventListener("message", _onWindowEvent);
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
              image: Assets.images.loginBg.toImageProvider,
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
                    child: Assets.images.loginLogo
                        .image(fit: BoxFit.cover, width: 300.w),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  // 临时登录入口
                  if (Env.envConfig.isDebugMode)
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
                          if (kIsWeb) {
                            final query = <String, String?>{
                              "web": "1",
                              "ref":
                                  "${window.location.origin}${RouteName.webLoginCallback}",
                              "invite_code":
                                  await URLQueryWorker.getInviteCode(),
                              "keyword": await URLQueryWorker.getKeyword()
                            };
                            final string = query.keys
                                .where((e) => query[e] != null)
                                .map((e) =>
                                    "$e=${Uri.encodeQueryComponent(query[e]!)}")
                                .join("&");

                            final url = "${SteamLink.login}?$string";
                            Log.d(url);
                            window.open(url, "_blank",
                                "height=700, width=1000, top=0, left=0, toolbar=no, menubar=no, scrollbars=no,resizable=no, location=no, status=no");
                            return;
                          }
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
                  String title = S.current.privacyAgreement;
                  String url = AgreementUrl.privacy.url;
                  NavigatorUtils.push(
                    context,
                    BrowserPageRoute(
                      url: url,
                      title: title,
                    ),
                  );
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
                  String title = S.current.userAgreement;
                  String url = AgreementUrl.user.url;
                  NavigatorUtils.push(
                    context,
                    BrowserPageRoute(
                      url: url,
                      title: title,
                    ),
                  );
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
                  String title = S.current.cookieClause;
                  String url = AgreementUrl.cookie.url;
                  NavigatorUtils.push(
                    context,
                    BrowserPageRoute(
                      url: url,
                      title: title,
                    ),
                  );
                },
            ),
          ],
        ),
      ),
    );
  }
}
