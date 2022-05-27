import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamTradeOfferURLUploaderCallback = Function(String? url);

class SteamTradeOfferURLUploader extends BrowserListener {
  SteamTradeOfferURLUploaderCallback? callback;

  SteamTradeOfferURLUploader(this.callback);

  _callback(String? url) {
    if (callback != null) {
      callback!(url);
    }
  }

  _fetchTradeOfferURL(
      WebViewController controller, BuildContext context) async {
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
        return _fetchTradeOfferURL(controller, context);
      }
      _callback(null);
    } catch (_) {
      final retry = await presentFailedRequireTryDialog(context);
      if (retry == true) {
        return _fetchTradeOfferURL(controller, context);
      }
      _callback(null);
    }
  }

  /// https://steamcommunity.com/profiles/id/tradeoffers/privacy
  /// https://steamcommunity.com/id/tradeoffers/privacy
  /// https://steamcommunity.com/tradeoffer/new/?partner
  bool _isSteamTradeOfferUrl(String url) {
    return (url.startsWith('https://steamcommunity.com') &&
            url.endsWith("tradeoffers/privacy")) ||
        url.contains('https://steamcommunity.com/tradeoffer/new/?partner');
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (_isSteamTradeOfferUrl(url)) {
      await _fetchTradeOfferURL(controller, context);
    }

    super.onWebViewFinishLoad(controller, url, context);
  }
}
