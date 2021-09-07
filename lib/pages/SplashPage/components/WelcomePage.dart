import 'package:flutter/material.dart';
import 'package:app_client/routes/navigator_util.dart';

import '../../../routes/routeName.dart';

/// 指引页面
class WelcomePage extends StatefulWidget {
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  String _info = '欢迎使用VSN';

  @override
  void initState() {
    super.initState();
    _initBanner();
  }

  /// App引导页逻辑。
  void _initBanner() async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Center(
            child: Text("$_info"),
          ),
        ],
      ),
      // 欢迎页测试按钮，手动跳转
      floatingActionButton: FloatingActionButton(
        heroTag: 'welcomBtn',
        child: Icon(Icons.navigate_next),
        onPressed: () {
          NavigatorUtils.popUntilRouteWithName(context, RouteName.appMain);
        },
      ),
    );
  }
}
