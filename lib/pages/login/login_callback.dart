import 'dart:html';

import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/material.dart';

/// web登陆回调页面
class LoginCallbackPage extends StatefulWidget {
  const LoginCallbackPage({
    Key? key,
  }) : super(key: key);

  @override
  State<LoginCallbackPage> createState() => _LoginCallbackPageState();
}

class _LoginCallbackPageState extends State<LoginCallbackPage> {
  @override
  void initState() {
    super.initState();
    Log.d("post message to ${window.location.origin}");
    Log.d(window.opener ?? 'no operer');
    window.opener?.postMessage("LOGIN_SUCCESS", window.location.origin);
    window.close();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Text('处理web登陆回调'),
      ),
    );
  }
}
