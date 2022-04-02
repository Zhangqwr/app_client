import 'package:cs2go_app/env_config.dart';

abstract class ApiConfig {
  /// 开发接口地址
  static String baseURL = Env.envConfig.apiBaseUrl;

  /// web接口地址 http://local.vs-n.cn
  static String webBaseURL = "http://local.vs-n.cn";
}
