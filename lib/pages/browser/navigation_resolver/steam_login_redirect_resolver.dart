import 'dart:async';
import 'dart:convert';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/events/login_process_done_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/widgets/browser/browser_navigation_resolver.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 拦截steam登陆重定向后的用户信息获取（ https://durian.test.vs-n.cn/api/login/steam/processlogin?openid.ns=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0&openid.mode=id_res&openid.op_endpoint=https%3A%2F%2Fsteamcommunity.com%2Fopenid%2Flogin&openid.claimed_id=https%3A%2F%2Fsteamcommunity.com%2Fopenid%2Fid%2F76561199049473828&openid.identity=https%3A%2F%2Fsteamcommunity.com%2Fopenid%2Fid%2F76561199049473828&openid.return_to=https%3A%2F%2Fdurian.test.vs-n.cn%2Fapi%2Flogin%2Fsteam%2Fprocesslogin&openid.response_nonce=2022-05-10T01%3A10%3A39ZD4CrI7uCNs6gM3jVrSPp%2BVdyyzY%3D&openid.assoc_handle=1234567890&openid.signed=signed%2Cop_endpoint%2Cclaimed_id%2Cidentity%2Creturn_to%2Cresponse_nonce%2Cassoc_handle&openid.sig=s%2FIHBEgQziGWkqAha7X1jLRrZPk%3D）。
/// 1. 避免浏览器显示具体的请求结果页。
/// 2. cookie自动处理，不需要额外手动保存。
class SteamLoginRedirectResolver implements BrowserNavigationResolver {
  @override
  BrowserNavigationResolverListener? listener;

  SteamLoginRedirectResolver({
    this.listener,
  });

  @override
  FutureOr<NavigationDecision> resolve(NavigationRequest request,
      WebViewController controller, BuildContext context) async {
    if (request.url.contains('api/login/steam/processlogin')) {
      context.showLoading();
      try {
        final response =
            await BaseNetWork.instance.openapi.dio.get(request.url);
        PackAccountRegedit? model = standardSerializers.fromJson(
            PackAccountRegedit.serializer, json.encode(response.data));
        context.hideLoading();

        /// 成功的情况，刷新用户信息。若刷新失败，认为登陆失败
        if (model != null && model.code == 0 && model.data != null) {
          Account? account =
              await defaultUserModel.refreshUserInfoWithNotLogin();
          if (account != null) {
            eventBusUtil.emit(LoginProcessSuccessfulEvent(
                user: LoginData(account: account, regedit: model.data)));
          } else {
            /// 移除token
            await MyCookie.removeAuthorizationCookie();
            _promptAndRedo(
                controller, S.current.fail + " " + S.current.pleaseRetry);
          }
          listener?.beforePreventRequest(this, request);
          return NavigationDecision.prevent;
        }
        _promptAndRedo(
            controller, S.current.fail + " " + S.current.pleaseRetry);
        listener?.beforePreventRequest(this, request);
        return NavigationDecision.prevent;
      } catch (e) {
        context.hideLoading();
        _promptAndRedo(controller, e.asErrorString());
        listener?.beforePreventRequest(this, request);
        return NavigationDecision.prevent;
      }
    }
    listener?.beforeNavigateRequest(this, request);
    return NavigationDecision.navigate;
  }

  _promptAndRedo(WebViewController controller, String error) {
    toastInfo(error);
    controller.loadUrl(SteamLink.login);
  }
}
