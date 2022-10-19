part of browser;

/// WebView的事件监听。
class BrowserListener {
  BrowserListener? nextListener;

  /// webview 创建了
  void onWebViewCreated(
      WebViewController controller, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    nextListener?.onWebViewCreated(controller, state);
  }

  /// 开始加载页面
  void onWebViewStartLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    nextListener?.onWebViewStartLoad(controller, url, state);
  }

  /// 更新加载进度
  void onWebViewProgressChanged(
      WebViewController controller, int progress, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    nextListener?.onWebViewProgressChanged(controller, progress, state);
  }

  /// 页面加载完成
  void onWebViewFinishLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    nextListener?.onWebViewFinishLoad(controller, url, state);
  }

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    nextListener?.onWebViewError(controller, error, state);
  }

  BrowserListener();

  factory BrowserListener.chain(List<BrowserListener> listeners) {
    assert(listeners.isNotEmpty);
    BrowserListener? pre;
    for (final item in listeners) {
      if (pre == null) {
        pre = item;
      } else {
        pre.nextListener = item;
        pre = item;
      }
    }
    return listeners.first;
  }
}
