import 'package:async/async.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:result_type/result_type.dart' as Third;
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamTradeOfferRobotCallback = void Function(
    Third.Result<bool, Object> result);

/// 自动处理报价
class SteamTradeOfferRobot extends BrowserListener {
  final SteamTradeOfferRobotCallback callback;

  SteamTradeOfferRobot({required this.callback});

  late final _memoizer = AsyncMemoizer();
  _callback(Third.Result<bool, Object> result) {
    _memoizer.runOnce(() => callback(result));
  }

  _do(WebViewController controller, {bool callbackWhenFail = false}) async {
    final url = await controller.currentUrl();
    if (url == null ||
        !url.contains(RegExp(r'^https?://steamcommunity.com/tradeoffer/\d+'))) {
      return;
    }

    /// 优先进行错误检查
    final error = await _getErrorMessage(controller);
    if (error.isNotEmpty) {
      _callback(Third.Failure(error));
      return;
    }

    /// 确认报价内容
    await _confirmTradeOfferContent(controller);

    /// 接受报价
    final handled = await _fireIfReady(controller);
    if (handled) {
      _callback(Third.Success(true));
    } else if (!handled && callbackWhenFail) {
      _callback(Third.Failure("NOT FOUND"));
    }
  }

  /// 检查是否为错误页面
  Future<String> _getErrorMessage(WebViewController controller) async {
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

  Future<bool> _checkIfConfirmTradeOfferContent(
      WebViewController controller) async {
    String ready = await controller.runJavascriptReturningResult("""
    (function () {
      const el = document.getElementById("you_ready");
      if (el && (!el.style || !el.style.display || el.style.display !== "none")) {
        return "1";
      }
      return "0";
    })();
    """);
    return ready == "1";
  }

  /// 确认报价交易内容
  Future<bool> _confirmTradeOfferContent(WebViewController controller) async {
    Log.d("start confirm content");

    /// 已经准备好了，就直接返回
    bool already = await _checkIfConfirmTradeOfferContent(controller);
    if (already) {
      Log.d("content confirm already finish. abort!");
      return true;
    }

    Log.d("toggle confirm content");

    /// 点击确认交易内容
    await controller.runJavascriptReturningResult("""
      (function () {
        const el = document.getElementById("you_notready");
        if (el) {
          el.click();
          return "1";
        }
        return "0";
      })();
      """);

    /// 再次检查
    await Future.delayed(Duration(milliseconds: 300));
    already = await _checkIfConfirmTradeOfferContent(controller);
    if (already) {
      Log.d("toggle confirm content success");
      return true;
    }

    Log.d("toggle confirm content failed. checking exceptions...");

    /// 点击了却没有准备好，说明有异常情况
    /// 1. 有弹窗确认
    await _tryConfirmGameYouNotPlayDialog(controller);

    already = await _checkIfConfirmTradeOfferContent(controller);
    return already;
  }

  Future<bool> _tryConfirmGameYouNotPlayDialog(
      WebViewController controller) async {
    Log.d("try confirm game you not play...");
    final ret = await controller.runJavascriptReturningResult("""
    (function () {
      const el = document.getElementsByClassName("btn_green_steamui")[0];
      if (el) {
        el.click();
        return "1";
      }
      return "0";
    })();
    """);
    Log.d("finish confirm game you not play: ${ret}");
    return ret == "1";
  }

  /// 检查是否可以确认该报价
  Future<bool> _fireIfReady(WebViewController controller) async {
    Log.d("fire trade offer");
    final ret = await controller.runJavascriptReturningResult("""
    (function () {
      const el = document.getElementsByClassName("trade_confirmbtn active")[0];
      if (el) {
        el.click();
        return "1";
      }
      return "0";
    })();
    """);

    if (ret != "1") {
      Log.d("fire trade offer failed");
      return false;
    }

    /// 已经处理好了，等待steam的请求完成
    await Future.delayed(Duration(seconds: 2));
    Log.d("fire trade offer success");
    return true;
  }

  /// 更新加载进度
  void onWebViewProgressChanged(WebViewController controller, int progress,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    await _do(controller);
    super.onWebViewProgressChanged(controller, progress, state);
  }

  /// 页面加载完成
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    await _do(controller, callbackWhenFail: true);
    super.onWebViewFinishLoad(controller, url, state);
  }

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    _callback(Third.Failure(error.description));
    super.onWebViewError(controller, error, state);
  }
}
