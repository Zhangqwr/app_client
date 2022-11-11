import 'dart:html';

import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';

/// web登陆回调页面
class LoginCallbackPage extends StatefulWidget {
  const LoginCallbackPage({Key? key}) : super(key: key);

  @override
  State<LoginCallbackPage> createState() => _LoginCallbackPageState();
}

class _LoginCallbackPageState extends State<LoginCallbackPage> {
  _resolveLoginResult() async {
    /// 避免无法读取window.location.href
    await Future.delayed(Duration(milliseconds: 500));

    /// 从url中解析token并存储
    final url = Uri.parse(window.location.href);
    final token = url.queryParameters["token"];
    if (token == null) {
      toastInfo(S.current.loginBySteam + S.current.fail + "(Token is empty)");
      return;
    }
    MyCookie.saveAuthorizationCookie(token);

    /// 通知登陆页面
    window.opener?.postMessage(
        "LOGIN_SUCCESS:${window.location.href}", window.location.origin);
    window.close();
  }

  @override
  void initState() {
    super.initState();
    _resolveLoginResult();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
