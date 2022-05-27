import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamApiKeyUploaderCallback = Function(String? apiKey);

class SteamApiKeyUploader extends BrowserListener {
  SteamApiKeyUploaderCallback? callback;

  SteamApiKeyUploader(this.callback);

  _callback(String? url) {
    if (callback != null) {
      callback!(url);
    }
  }

  _fetchApiKey(WebViewController controller, BuildContext context) async {
    try {
      String tradeOfferURL = await controller.runJavascriptReturningResult("""
      window.document.getElementById("trade_offer_access_url").value
      """);
      final success = await SteamUtils.modifyTradeUrl(tradeOfferURL);
      if (success) {
        _callback(tradeOfferURL);
        return;
      }
      final retry = await presentFailedRequireTryDialog(context);
      if (retry == true) {
        return _fetchApiKey(controller, context);
      }
      _callback(null);
    } catch (_) {
      final retry = await presentFailedRequireTryDialog(context);
      if (retry == true) {
        return _fetchApiKey(controller, context);
      }
      _callback(null);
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
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (_isSteamApiKeyUrl(url)) {
      await _fetchApiKey(controller, context);
    }

    super.onWebViewFinishLoad(controller, url, context);
  }
}
