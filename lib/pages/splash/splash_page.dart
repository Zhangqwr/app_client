import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_config.dart' show AppConfig;
import '../../routes/route_name.dart';
import 'components/ad_page.dart';

/// 闪屏页。
class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late Widget child;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    _initAsync();
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  _initAsync() async {
    setState(() {
      /// 是否显示引导页。
      //if (isNew) {
      //  SpUtil.putBool(CacheConstants.guideKey, false);
      //  child = WelcomePage();
      //} else {
      child = const AdPage();
      //}
    });

    /// 调试阶段，直接跳过此组件
    if (AppConfig.notSplash) {
      Future.delayed(Duration.zero, () {
        Navigator.pushReplacementNamed(context, RouteName.appMain);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      resizeToAvoidBottomInset: false,
    );
  }
}
