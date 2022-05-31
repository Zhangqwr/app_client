import 'package:cs2go_app/env_config.dart';
import 'package:flutter/material.dart';

class AppConfig {
  /// 设计稿尺寸 宽750 高1334
  static Size screenSize = const Size(750, 1334);

  /// 是否开启LogUtil类打印方法
  static const printFlag = true;

  /// 是否直接跳过闪屏页面，
  static const notSplash = true;

  /// 是否跳过引导页面
  static const isShowWelcome = false;

  /// 网络加载通用缺省图
// static final defaultImage =
//     Env.envConfig.ossUrl + '/images/default_avatar.png';

  /// 网络加载头像缺省图
// static final defaultAvatar =
//     Env.envConfig.ossUrl + '/images/default_avatar.png';

  /// 闪屏后跳转的页面（方便调试），需notSplash参数为true才有效果
// static String directPageName = RouteName.appMain;
}
