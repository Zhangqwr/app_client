part of browser;

/// 构建WebView需要的前置参数
class BrowserDependency {
  /// 初始cookie
  final List<WebViewCookie> initialCookies;

  BrowserDependency({required this.initialCookies});

  BrowserDependency copyWith({List<WebViewCookie>? initialCookies}) {
    return BrowserDependency(
      initialCookies: initialCookies ?? this.initialCookies,
    );
  }
}
