import 'dart:io';

import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DemoScreenRotate extends StatefulWidget {
  const DemoScreenRotate({Key? key}) : super(key: key);

  @override
  _DemoScreenRotateState createState() => _DemoScreenRotateState();
}

class _DemoScreenRotateState extends State<DemoScreenRotate> {
  final MethodChannel _channel = const MethodChannel('flutter_ios_device');
  final MethodChannel _channelTime =
      const MethodChannel('flutter_ios_system_uptime');

  final MethodChannel androidChannel =
      const MethodChannel("flutter_android_channel");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text('测试屏幕旋转'),
      ),
      body: CustomScrollView(
        slivers: [
          _buildItem('当前仅限测试iPhone平台，需要在iOS项目中添加对应的插件', () {}),
          _buildItem('正向', () {
            if (Platform.isIOS) {
              changeScreenOrientation(DeviceOrientation.portraitUp);
            }
          }),
          _buildItem('向左', () {
            if (Platform.isIOS) {
              changeScreenOrientation(DeviceOrientation.landscapeLeft);
            }
          }),
          _buildItem('向右', () {
            if (Platform.isIOS) {
              changeScreenOrientation(DeviceOrientation.landscapeRight);
            }
          }),
          _buildItem('获取启动时间', () {
            if (Platform.isIOS) {
              _channelTime
                  .invokeMethod('get_time')
                  .then((value) => toastInfo('开机到现在：$value s'));
            } else if (Platform.isAndroid) {
              androidChannel
                  .invokeMethod("flutter_android_system_uptime")
                  .then((value) => toastInfo('开机到现在：$value s'));
            }
          }),
        ],
      ),
    );
  }

  SliverToBoxAdapter _buildItem(String title, GestureTapCallback? onTap) {
    return SliverToBoxAdapter(
      child: InkWell(
        onTap: onTap,
        child: Container(padding: const EdgeInsets.all(16), child: Text(title)),
      ),
    );
  }

  Future<void> changeScreenOrientation(DeviceOrientation orientation) {
    String o;
    switch (orientation) {
      case DeviceOrientation.portraitUp:
        o = 'portraitUp';
        break;
      case DeviceOrientation.portraitDown:
        o = 'portraitDown';
        break;
      case DeviceOrientation.landscapeLeft:
        o = 'landscapeLeft';
        break;
      case DeviceOrientation.landscapeRight:
        o = 'landscapeRight';
        break;
    }
    return _channel.invokeMethod('change_screen_orientation', [o]);
  }
}
