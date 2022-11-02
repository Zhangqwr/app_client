import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';

import 'login.dart';

class TmpLoginWidget extends StatefulWidget {
  final UserModel userModel;
  final LoginProgressHandler? onResult;
  const TmpLoginWidget({Key? key, this.onResult, required this.userModel})
      : super(key: key);

  @override
  _TmpLoginWidgetState createState() => _TmpLoginWidgetState();
}

class _TmpLoginWidgetState extends State<TmpLoginWidget> {
  final FocusNode _focusNode = FocusNode();
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text('临时登录入口'),
          TextField(
            keyboardType: TextInputType.number,
            controller: _controller,
            style: const TextStyle(color: Colors.blue),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: '用户id',
            ),
            onEditingComplete: () {
              Log.d('onEditingComplete');
            },
            onChanged: (v) {
              Log.d('onChanged:' + v);
            },
            onSubmitted: (v) {
              FocusScope.of(context).requestFocus(_focusNode);
              Log.d('onSubmitted:' + v);
              _controller.clear();
            },
          ),
          BtnCustomWidget(
            title: '登录',
            padding: const EdgeInsets.all(16),
            onPressed: () {
              loginByCode();
            },
          )
        ],
      ),
    );
  }

  //登录
  loginByCode() async {
    try {
      final instance = BaseNetWork.instance.openapi.getLoginApi();
      var result =
          await instance.anyone(id: int.tryParse(_controller.text) ?? 0);

      // List<dynamic>  dCookies = await persistCookieJar.loadForRequest(Uri.parse(ApiConfig.baseURL));
      //
      // String? token = null;
      // for (int i = 0; i < dCookies.length ; i ++){
      //   var c = dCookies[i];
      //   logger.i("c: ${c}");
      //   logger.i("after set cookie : ${c.name} ${c.value}  size: ${dCookies.length} ");
      //   if (c.name == "Authorization"){
      //     token = c.value;
      //   }
      // }
      // logger.i("token: ${token}");

      if (result.data!.code == 0) {
        // TimerUtils.finishTimer();
        widget.userModel.saveUser(result.data!.data!);
        eventBusUtil.emit(LoginEvent(
            LoginData(account: result.data!.data!, isNewUser: false)));
        if (widget.onResult != null) {
          widget.onResult!(user: widget.userModel.user);
          context.router.pop();
        } else {
          //登录成功，回到首页
          // context.router.popUntilRoot();
          NavigatorUtils.goBack(context);
        }
      } else {
        toastInfo('登录失败');
      }
    } catch (e) {
      toastInfo('登录失败');
      Log.d(e);
    }
  }
}
