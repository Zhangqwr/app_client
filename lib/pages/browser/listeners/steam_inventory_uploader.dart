import 'dart:async';
import 'dart:convert';

import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamInventoryUploaderCallback = Function(SteamInfoPageResult result);

class SteamInventoryUploader extends BrowserListener {
  final bool widgetVisible;

  /// 只读模式
  final bool readonly;

  final SteamInventoryUploaderCallback? onResult;

  SteamInventoryUploader({
    required this.widgetVisible,
    this.readonly = true,
    this.onResult,
  });

  _callback(SteamInfoPageResult result) {
    if (onResult != null) {
      onResult!(result);
    }
  }

  bool _isInventoryURL(String url) {
    return url.contains('https://steamcommunity.com/profiles') &&
        url.contains('edit/settings');
  }

  Future<bool> _isRequiredInfoPublic(WebViewController controller) async {
    String configString = await controller.runJavascriptReturningResult("""
    window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit')
    """);
    configString = configString.trimJSONChars();
    Map<String, dynamic> object =
        json.decode(configString) as Map<String, dynamic>;

    // 0-未获取 1-私密 2-好友可见 3-公开 4-个资未公开
    Map<String, dynamic> privacys = object["Privacy"] as Map<String, dynamic>;
    int totalPrivacy = privacys["PrivacySettings"]["PrivacyProfile"] as int;
    int inventoryPrivacy =
        privacys["PrivacySettings"]["PrivacyInventory"] as int;
    bool public = totalPrivacy == 3 && inventoryPrivacy == 3;
    return public;
  }

  /// 公开个人资料
  _setPersonalInfoPublic(WebViewController controller) async {
    /// 展开设置菜单
    await controller.runJavascript("""
    window.document.getElementsByClassName('ProfilePrivacyDropDown')[1].click()
    """);

    /// 等待元素展开
    await Future.delayed(const Duration(microseconds: 200));

    /// 模拟点击
    await controller.runJavascript("""
    window.document.getElementsByClassName('contextMenuItem')[0].click()
    """);

    /// 等待steam网络返回
    await Future.delayed(const Duration(microseconds: 2000));
  }

  /// 公开库存
  _setInventoryPublic(WebViewController controller) async {
    /// 展开设置菜单
    await controller.runJavascript("""
    window.document.getElementsByClassName('ProfilePrivacyDropDown')[4].click()
    """);

    /// 等待元素展开
    await Future.delayed(const Duration(microseconds: 200));

    /// 模拟点击
    await controller.runJavascript("""
    window.document.getElementsByClassName('contextMenuItem')[0].click()
    """);

    /// 等待steam网络返回
    await Future.delayed(const Duration(microseconds: 2000));
  }

  _do(WebViewController controller, State<BrowserWidget> state) async {
    try {
      bool public = await _isRequiredInfoPublic(controller);

      if (readonly) {
        _callback(SteamInfoPageSuccessResult<bool>(info: public));
        return;
      }

      if (public == false) {
        // TODO: 模拟用户的过程可能失败，并没有处理。
        await _setPersonalInfoPublic(controller);
        await _setInventoryPublic(controller);
      }
      public = await _isRequiredInfoPublic(controller);
      _callback(SteamInfoPageSuccessResult<bool>(info: public));
    } catch (e) {
      if (widgetVisible) {
        final retry = await presentFailedRequireTryDialog(
            state.context, e.asErrorString());
        if (retry == true) {
          return _do(controller, state);
        }
      }
      _callback(SteamInfoPageFailResult(reason: e));
    }
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (_isInventoryURL(url) == false) {
      return;
    }

    await _do(controller, state);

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
