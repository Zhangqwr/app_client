// 环境配置
class EnvConfig {
  final String appTitle;
  final String apiBaseUrl;
  final String appMode;
  final String domain;

  /// 域名
  final String webBaseUrl;

  /// 网页地址
  final String ossUrl;

  /// oss地址

  EnvConfig({
    required this.appTitle,
    required this.apiBaseUrl,
    required this.appMode,
    required this.domain,
    required this.webBaseUrl,
    required this.ossUrl,
  });
}

// 获取的配置信息
class Env {
  // 获取到当前环境
  static const appEnv = String.fromEnvironment(EnvName.envKey);

  // dev&test环境
  static final EnvConfig _debugConfig = EnvConfig(
    appTitle: "CS2GO",
    appMode: "debug",
    apiBaseUrl: "https://durian.test.vs-n.cn",
    domain: "vs-n.cn",
    webBaseUrl: "https://cs2gotest.vs-n.cn",
    ossUrl: "https://cs2go.oss-cn-hongkong.aliyuncs.com",
  );
  // 预生产环境
  static final EnvConfig _preReleaseConfig = EnvConfig(
    appTitle: "CS2GO",
    appMode: "preRelease",
    apiBaseUrl: "https://ppeapi.cs2go.com",
    domain: "cs2go.com",
    webBaseUrl: "https://ppe.cs2go.com",
    ossUrl: "https://cs2go.oss-cn-hongkong.aliyuncs.com",
  );
  // 生产环境
  static final EnvConfig _releaseConfig = EnvConfig(
    appTitle: "CS2GO",
    appMode: "release",
    apiBaseUrl: "https://api.cs2go.com",
    domain: "vs-n.cn",
    webBaseUrl: "https://cs2gotest.vs-n.cn",
    ossUrl: "https://cs2go.oss-cn-hongkong.aliyuncs.com",
  );

  static EnvConfig get envConfig => _getEnvConfig();

// 根据不同环境返回对应的环境配置
  static EnvConfig _getEnvConfig() {
    switch (appEnv) {
      case EnvName.debug:
        return _debugConfig;
      case EnvName.release:
        return _releaseConfig;
      case EnvName.preRelease:
        return _preReleaseConfig;
      default:
        return _debugConfig;
    }
  }
}

// 声明的环境
abstract class EnvName {
  // 环境key
  static const String envKey = "DART_DEFINE_APP_ENV";
  // 环境value
  static const String debug = "debug";
  static const String release = "release";
  static const String preRelease = "preRelease";
}
