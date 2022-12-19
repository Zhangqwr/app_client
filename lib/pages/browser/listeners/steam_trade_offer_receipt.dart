import 'package:async/async.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamTradeOfferExceptionCheckerCallback = Function(String error);

typedef SteamTradeOfferReceiptCallback = void Function();

/// 提取报价自动完成信息 https://steamcommunity.com/trade/4605523905127954675/receipt
class SteamTradeOfferReceipt extends BrowserListener {
  final SteamTradeOfferReceiptCallback callback;
  SteamTradeOfferReceipt({required this.callback});
  late final _memoizer = AsyncMemoizer();

  Future<bool> _checkHasReceipt(WebViewController controller) async {
    final url = await controller.currentUrl();
    if (url == null) {
      return false;
    }
    final ret =
        url.contains(RegExp(r'^https?://steamcommunity.com/trade/\d+/receipt'));
    if (ret) {
      _memoizer.runOnce(callback);
    }
    return ret;
  }

  /// 更新加载进度
  void onWebViewProgressChanged(WebViewController controller, int progress,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    final error = await _checkHasReceipt(controller);
    if (error) {
      return;
    }
    super.onWebViewProgressChanged(controller, progress, state);
  }

  /// 页面加载完成
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    final error = await _checkHasReceipt(controller);
    if (error) {
      return;
    }
    super.onWebViewFinishLoad(controller, url, state);
  }
}
