import 'package:webview_flutter/platform_interface.dart';

class BrowserDependency {
  final List<WebViewCookie> initialCookies;

  BrowserDependency({required this.initialCookies});

  BrowserDependency copyWith({List<WebViewCookie>? initialCookies}) {
    return BrowserDependency(
      initialCookies: initialCookies ?? this.initialCookies,
    );
  }
}
