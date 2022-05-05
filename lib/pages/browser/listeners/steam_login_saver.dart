import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 登陆后的用户信息获取。若过程存在异常，则重新登陆。
/// [SteamLoginSaver]在链式处理过程中，会中断后续Listener。
class SteamLoginSaver extends BrowserListener {
  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    Log.d('SteamLoginSaver in progress');
    if (!url.contains('api/login/steam/processlogin')) {
      return super.onWebViewFinishLoad(controller, url, context);
    }
    const js = 'window.document.querySelector("pre").innerText';
    final responseJSON =
        (await controller.runJavascriptReturningResult(js)).trimJSONChars();
    PackAccountRegedit? model = standardSerializers.fromJson(
        PackAccountRegedit.serializer, responseJSON);
    if (model == null) {
      Log.d("unable decode response data");
      _promptAndRedo(controller, S.current.fail + " " + S.current.pleaseRetry);
      return;
    }

    if (model.code != 0) {
      Log.d("failed (${model.msg})");
      _promptAndRedo(controller, model.msg ?? S.current.unknownError);
      return;
    }

    if (model.data == null) {
      Log.d("no response data");
      _promptAndRedo(controller, S.current.fail + " " + S.current.pleaseRetry);
      return;
    }

    // 根据用户状态判断是登陆还是注册，完成后续流程

    if (model.data?.state != 1000) {
      /// 登陆流程 更新用户信息
      await defaultUserModel.refreshUserInfoWithNotLogin();
      Log.d('login success');
      context.router.popUntilRoot();
    } else {
      /// 注册流程
      Log.d('register success');
      Account? newUser = await defaultUserModel.refreshUserInfoWithNotLogin();
      if (newUser != null) {
        NavigatorUtils.replaceRoute(
            context, SteamInfoPageRoute(accountInfo: model));
        return;
      }
    }

    // super.onWebViewFinishLoad(controller, url, context);
  }

  _promptAndRedo(WebViewController controller, String error) {
    toastInfo(error);
    controller.loadUrl(SteamLink.login);
  }
}
