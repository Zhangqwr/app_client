import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';

class AboutPage extends StatelessWidget {
  AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
      "关于",context,
      SafeArea(
        child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              Expanded(
                  child: Column(children: [
                Container(
                  width: 70,
                  margin: EdgeInsets.only(top: 50),
                  child: Image.asset(Assets.images.home.logoPic.path),
                ),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 20),
                  child: SelectableText("VSN",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 20),
                  child: SelectableText("Version 1.0.2.14.20210624001",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white)),
                ),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 20),
                  child: SelectableText("https://www.vs-n.cn",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white)),
                )
              ])),
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 20),
                child: SelectableText("《用户协议》", textAlign: TextAlign.center,
                    onTap: () {
                  String title = Uri.encodeComponent("用户协议");
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/user_agreement');
                  NavigatorUtils.push(
                      context, WebViewPageRoute(title: title, url: url));
                }, style: TextStyle(color: AppColors.primaryBtn)),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 30),
                child: SelectableText("《隐私政策》", textAlign: TextAlign.center,
                    onTap: () {
                  String title = Uri.encodeComponent("隐私政策");
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/privacy_agreement');
                  NavigatorUtils.push(
                      context, WebViewPageRoute(title: title, url: url));
                }, style: TextStyle(color: AppColors.primaryBtn)),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 20),
                child: SelectableText("四川睿智星球科技有限公司@版权所有",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.settingTitle)),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 20),
                child: SelectableText("2021 vs-n.cn All rights reserved.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.settingTitle)),
              )
            ])),
      ),
    );
  }
}
