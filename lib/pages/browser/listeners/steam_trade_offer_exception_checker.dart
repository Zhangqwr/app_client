import 'package:async/async.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamTradeOfferExceptionCheckerCallback = Function(String error);

/// 提取报价错误信息 https://steamcommunity.com/tradeoffer/5562973466/
class SteamTradeOfferExceptionChecker extends BrowserListener {
  final SteamTradeOfferExceptionCheckerCallback callback;
  SteamTradeOfferExceptionChecker({required this.callback});

  late final _memoizer = AsyncMemoizer();

  Future<bool> _checkHasError(WebViewController controller) async {
    final message = await _getErrorMessage(controller);
    Log.d("SteamTradeOfferExceptionChecker check error: $message");
    if (message.isNotEmpty) {
      _memoizer.runOnce(() => callback(message));
      return true;
    }
    return false;
  }

  Future<String> _getErrorMessage(WebViewController controller) async {
    final url = await controller.currentUrl();
    if (url == null ||
        !url.contains("https://steamcommunity.com/tradeoffer/")) {
      return "";
    }
    final ret = controller.runJavascriptReturningResult("""
    (function () {
      const el = document.getElementById("error_msg");
      if (el) {
        return el.innerText;
      }
      return "";
    })();
    """);
    return ret;
  }

  /// 更新加载进度
  void onWebViewProgressChanged(WebViewController controller, int progress,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    final error = await _checkHasError(controller);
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
    final error = await _checkHasError(controller);
    if (error) {
      return;
    }
    super.onWebViewFinishLoad(controller, url, state);
  }
}
