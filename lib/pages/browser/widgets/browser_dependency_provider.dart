import 'package:cs2go_app/pages/browser/browser_dependency.dart';

class BrowserDependencyProvider {
  BrowserDependencyProvider? dependency;
  Future<BrowserDependency> getDependency() {
    if (dependency != null) {
      return dependency!.getDependency();
    }
    return Future.value(BrowserDependency(initialCookies: []));
  }

  BrowserDependencyProvider();

  factory BrowserDependencyProvider.chain(
      List<BrowserDependencyProvider> providers) {
    assert(providers.isNotEmpty);
    BrowserDependencyProvider? pre;
    for (final item in providers) {
      if (pre == null) {
        pre = item;
      } else {
        pre.dependency = item;
        pre = item;
      }
    }
    return providers.first;
  }
}
