part of browser;

/// [BrowserDependency]的提供者，可以异步生成依赖
class BrowserDependencyProvider {
  /// 该类的依赖项
  BrowserDependencyProvider? dependency;

  /// 获取[BrowserDependency]对象
  Future<BrowserDependency> generateDependency(String? initialUrl) {
    if (dependency != null) {
      return dependency!.generateDependency(initialUrl);
    }

    return Future.value(BrowserDependency(initialCookies: []));
  }

  BrowserDependencyProvider();

  /// 构造链式依赖
  factory BrowserDependencyProvider.reverseChain(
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
