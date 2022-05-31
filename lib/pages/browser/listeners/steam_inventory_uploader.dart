import 'dart:convert';
import 'dart:typed_data';

import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SteamInventoryUploader extends BrowserListener {
  /// 只读模式
  final bool readonly;

  SteamInventoryUploader({
    this.readonly = true,
  });

  bool _isInventoryURL(String url) {
    return url.contains('https://steamcommunity.com/profiles') &&
        url.contains('edit/settings');
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (_isInventoryURL(url) == false) {
      return;
    }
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

    /// 展开设置菜单
    await controller.runJavascriptReturningResult("""
    window.document.getElementsByClassName('ProfilePrivacyDropDown')[1].click()
    """);

    /// 准备数据
    privacys["PrivacySettings"]["PrivacyProfile"] = 3;
    privacys["PrivacySettings"]["PrivacyInventory"] = 3;
    final formData = FormData.fromMap(privacys);

    final body = await formData.readAsBytes();
    final request = WebViewRequest(
      uri: Uri.parse(
          'https://steamcommunity.com/profiles/76561199049473828/ajaxsetprivacy/'),
      method: WebViewRequestMethod.post,
      headers: {
        // "Accept": "application/json, text/plain, */*",
        "Content-Type": "multipart/form-data; boundary=${formData.boundary}",
      },
      body: Uint8List.fromList(body),
    );
    controller.loadRequest(request);

    super.onWebViewFinishLoad(controller, url, context);
  }
}
