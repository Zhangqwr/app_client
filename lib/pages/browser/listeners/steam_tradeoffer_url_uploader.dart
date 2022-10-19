import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamTradeOfferURLUploaderCallback = Function(
    SteamInfoPageResult result);

class SteamTradeOfferURLUploader extends BrowserListener {
  final bool widgetVisible;
  SteamTradeOfferURLUploaderCallback? onResult;

  SteamTradeOfferURLUploader({
    required this.widgetVisible,
    this.onResult,
  });

  _callback(SteamInfoPageResult result) {
    if (onResult != null) {
      onResult!(result);
    }
  }

  _fetchTradeOfferURL(
      WebViewController controller, State<BrowserWidget> state) async {
    try {
      String tradeOfferURL = await controller.runJavascriptReturningResult("""
      window.document.getElementById("trade_offer_access_url").value
      """);
      final response = await BaseNetWork.instance.openapi
          .getAccountApi()
          .modifyTradeUrl(
            updateTradeURL: UpdateTradeURL((b) => b..tradeUrl = tradeOfferURL),
          );
      if (response.data!.code == 0) {
        _callback(SteamInfoPageSuccessResult<String>(info: tradeOfferURL));
        return;
      }
      _callback(SteamInfoPageFailResult(reason: response.data!));
    } catch (e) {
      if (widgetVisible) {
        final retry = await presentFailedRequireTryDialog(
            state.context, e.asErrorString());
        if (retry == true) {
          return _fetchTradeOfferURL(controller, state);
        }
      }
      _callback(SteamInfoPageFailResult(reason: e));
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
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (_isSteamTradeOfferUrl(url)) {
      await _fetchTradeOfferURL(controller, state);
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
