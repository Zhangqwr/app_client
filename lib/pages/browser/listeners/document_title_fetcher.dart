import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef DocumentTitleFetcherCallback = void Function(String title);

/// 获取文档标题。依赖webview的加载回调。
class DocumentTitleFetcher extends BrowserListener {
  final DocumentTitleFetcherCallback callback;

  /// 获取到的title
  String? _title;

  /// 加载过程中获取一次title
  bool _fetchTitleWhenProgress = false;

  DocumentTitleFetcher(this.callback);

  _fetchTitle(WebViewController controller) async {
    final title = await controller.getTitle();
    Log.d("DocumentTitleFetcher _fetchTitle: $title");
    if (_title != title) {
      _title = title;
      callback(_title ?? '');
    }
  }

  /// 开始加载页面
  @override
  void onWebViewStartLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    _fetchTitle(controller);
    Log.d('DocumentTitleFetcher onWebViewStartLoad');
    super.onWebViewStartLoad(controller, url, state);
  }

  /// 更新加载进度
  @override
  void onWebViewProgressChanged(
      WebViewController controller, int progress, State<BrowserWidget> state) {
    if (_fetchTitleWhenProgress == false && progress > 50) {
      _fetchTitleWhenProgress = true;
      Log.d('DocumentTitleFetcher onWebViewProgressChanged');
      _fetchTitle(controller);
    }
    super.onWebViewProgressChanged(controller, progress, state);
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    Log.d('DocumentTitleFetcher onWebViewFinishLoad');
    _fetchTitle(controller);
    super.onWebViewFinishLoad(controller, url, state);
  }
}
