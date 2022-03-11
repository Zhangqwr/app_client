import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class WechatPage extends StatefulWidget {
  const WechatPage({
    Key? key,
  }) : super(key: key);

  @override
  _WechatPageState createState() => _WechatPageState();
}

class _WechatPageState extends State<WechatPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text("饰品交易"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
        child: Container(),
      ),
    );
  }
}
