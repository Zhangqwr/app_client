import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamApiKeyUploaderCallback = Function(SteamInfoPageResult result);

class SteamApiKeyUploader extends BrowserListener {
  final bool widgetVisible;

  final SteamApiKeyUploaderCallback? callback;

  SteamApiKeyUploader({
    this.callback,
    this.widgetVisible = true,
  });

  _callback(SteamInfoPageResult result) {
    if (callback != null) {
      callback!(result);
    }
  }

  _fetchApiKey(WebViewController controller, State<BrowserWidget> state) async {
    try {
      String key = await controller.runJavascriptReturningResult("""
      window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText
      """);
      key = key.replaceAll(' ', '').split(":")[1];
      final response = await BaseNetWork.instance.openapi
          .getAccountApi()
          .modifySteamApi(
              updateSteamApiKey: UpdateSteamApiKey((b) => b..apiKey = key));
      if (response.data!.code == 0) {
        _callback(SteamInfoPageSuccessResult<String>(info: key));
        return;
      }
      _callback(SteamInfoPageFailResult(reason: response.data!));
    } catch (e) {
      ///请求出错，可见情况下重试
      if (widgetVisible) {
        final retry = await presentFailedRequireTryDialog(
            state.context, e.asErrorString());
        if (retry == true) {
          return _fetchApiKey(controller, state);
        }
      }
      _callback(SteamInfoPageFailResult(reason: e));
    }
  }

  /// https://steamcommunity.com/dev/apikey
  /// https://steamcommunity.com/dev/registerkey
  bool _isSteamApiKeyUrl(String url) {
    return url.contains('https://steamcommunity.com/dev/apikey') ||
        url.contains('https://steamcommunity.com/dev/registerkey');
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (_isSteamApiKeyUrl(url)) {
      await _fetchApiKey(controller, state);
    }

    super.onWebViewFinishLoad(controller, url, state);
  }

  /// 加载出错
  @override
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) {
    _callback(SteamInfoPageFailResult(reason: error));
    super.onWebViewError(controller, error, state);
  }
}
