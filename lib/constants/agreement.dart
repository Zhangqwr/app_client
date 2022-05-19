import 'package:cs2go_app/env_config.dart';
import 'package:flutter/material.dart';

/// 项目中用到的协议路径
enum AgreementUrl {
  user, // 用户协议
  privacy, // 隐私政策
  cookie, // Cookie协议
}

extension AgreementUrlExtension on AgreementUrl {
  // 获取对应协议对应的url
  String get url {
    String suffixUrl = "";
    switch (this) {
      case AgreementUrl.user:
        suffixUrl = "/agreement/user";
        break;
      case AgreementUrl.privacy:
        suffixUrl = "/agreement/privacy";
        break;
      case AgreementUrl.cookie:
        suffixUrl = "/agreement/cookie";
        break;
    }

    return Env.envConfig.webBaseUrl + suffixUrl;
  }
}
