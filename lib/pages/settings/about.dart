import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  _AboutPageState createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  String versionText = "Version -";

  Future<String> getVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      versionText = "Version " + packageInfo.version;
    });
    return packageInfo.version;
  }

  @override
  initState() {
    super.initState();
    getVersion();
  }

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
      S.of(context).settingAbout,
      context,
      SafeArea(
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              Expanded(
                  child: Column(children: [
                Container(
                  width: 70,
                  margin: const EdgeInsets.only(top: 50),
                  child: Image.asset(Assets.images.home.logoPic.path),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: const SelectableText("CS2GO",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontSize: 20)),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: SelectableText(versionText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.black)),
                ),
                // Container(
                //   width: double.infinity,
                //   margin: EdgeInsets.only(top: 20),
                //   child: SelectableText("https://www.vs-n.cn",
                //       textAlign: TextAlign.center,
                //       style: TextStyle(color: Colors.white)),
                // )
              ])),
              Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 20),
                  child: RichText(
                      text: TextSpan(children: [
                    WidgetSpan(
                      child: SelectableText("《用户协议》",
                          textAlign: TextAlign.center, onTap: () {
                        String title = Uri.encodeComponent("用户协议");
                        String url = Uri.encodeComponent(
                            'https://vs-n.cn/user_agreement');
                        NavigatorUtils.push(
                            context,
                            WebViewPageRoute(
                                title: title,
                                url: url,
                                token: null,
                                initialCookies: const []));
                      }, style: const TextStyle(color: AppColors.linkText)),
                    ),
                    WidgetSpan(
                        child: SelectableText("《隐私协议》",
                            textAlign: TextAlign.center, onTap: () {
                      String title = Uri.encodeComponent("隐私协议");
                      String url = Uri.encodeComponent(
                          'https://vs-n.cn/privacy_agreement');
                      NavigatorUtils.push(
                          context,
                          WebViewPageRoute(
                              title: title,
                              url: url,
                              token: null,
                              initialCookies: const []));
                    }, style: const TextStyle(color: AppColors.linkText))),
                    WidgetSpan(
                        child: SelectableText("《cookie条款》",
                            textAlign: TextAlign.center, onTap: () {
                      String title = Uri.encodeComponent("cookie条款");
                      String url = Uri.encodeComponent(
                          'https://vs-n.cn/privacy_agreement');
                      NavigatorUtils.push(
                          context,
                          WebViewPageRoute(
                              title: title,
                              url: url,
                              token: null,
                              initialCookies: const []));
                    }, style: const TextStyle(color: AppColors.linkText)))
                  ]))),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                child: const SelectableText("成都猫狗二兄弟网络科技有限公司",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.unselectedText)),
              ),
              // Container(
              //   width: double.infinity,
              //   margin: EdgeInsets.only(bottom: 20),
              //   child: SelectableText("2021 vs-n.cn All rights reserved.",
              //       textAlign: TextAlign.center,
              //       style: TextStyle(color: AppColors.settingTitle)),
              // )
            ])),
      ),
    );
  }
}
