part of browser;

class BrowserDependency {
  final List<WebViewCookie> initialCookies;

  BrowserDependency({required this.initialCookies});

  BrowserDependency copyWith({List<WebViewCookie>? initialCookies}) {
    return BrowserDependency(
      initialCookies: initialCookies ?? this.initialCookies,
    );
  }
}
