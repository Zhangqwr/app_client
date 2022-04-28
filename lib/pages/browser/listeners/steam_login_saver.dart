import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 登陆后的用户信息获取
class SteamLoginSaver extends BrowserListener {
  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    const js = 'window.document.querySelector("pre").innerText';
    final responseJSON =
        (await controller.runJavascriptReturningResult(js)).trimJSONChars();
    PackAccountRegedit? model = standardSerializers.fromJson(
        PackAccountRegedit.serializer, responseJSON);
    if (model == null) {
      throw 'No Response';
    }

    if (model.code != 0) {
      throw model.msg ?? S.current.unknownError;
    }

    // TODO: 根据用户状态判断是登陆还是注册，完成后续流程

    if (model.data?.state != 1000) {
      /// 登陆流程 更新用户信息
      await defaultUserModel.refreshUserInfoWithNotLogin();
      context.router.popUntilRoot();
    } else {
      /// 注册流程
      Account? newUser = await defaultUserModel.refreshUserInfoWithNotLogin();
      if (newUser != null) {
        NavigatorUtils.replaceRoute(
            context, SteamInfoPageRoute(accountInfo: model));
        return;
      }
    }

    // super.onWebViewFinishLoad(controller, url, context);
  }
}
