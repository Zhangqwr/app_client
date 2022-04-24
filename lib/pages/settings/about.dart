import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';

/// 关于页面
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
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10), //圆角度数
                      child: Image(
                        image: Assets.images.logo,
                      )),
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
                      child: SelectableText('《${S.current.userAgreement}》',
                          textAlign: TextAlign.center, onTap: () {
                        EventTrackerSetting.clickAboutAgreementUrl(
                            'user_agreement');
                        String title =
                            Uri.encodeComponent(S.current.userAgreement);
                        String url = Uri.encodeComponent(
                            'https://vs-n.cn/user_agreement');
                        NavigatorUtils.push(
                            context,
                            WebViewPageRoute(
                                title: title,
                                url: url,
                                token: null,
                                initialCookies: const []));
                      },
                          style: const TextStyle(
                              color: AppColors.linkText, fontSize: 12)),
                    ),
                    WidgetSpan(
                        child: SelectableText('《${S.current.privacyAgreement}》',
                            textAlign: TextAlign.center, onTap: () {
                      EventTrackerSetting.clickAboutAgreementUrl(
                          'privacy_agreement');
                      String title =
                          Uri.encodeComponent(S.current.privacyAgreement);
                      String url = Uri.encodeComponent(
                          'https://vs-n.cn/privacy_agreement');
                      NavigatorUtils.push(
                          context,
                          WebViewPageRoute(
                              title: title,
                              url: url,
                              token: null,
                              initialCookies: const []));
                    },
                            style: const TextStyle(
                                color: AppColors.linkText, fontSize: 12))),
                    WidgetSpan(
                        child: SelectableText('《${S.current.cookieClause}》',
                            textAlign: TextAlign.center, onTap: () {
                      EventTrackerSetting.clickAboutAgreementUrl(
                          'cookie_clause');
                      String title =
                          Uri.encodeComponent(S.current.cookieClause);
                      String url = Uri.encodeComponent(
                          'https://vs-n.cn/privacy_agreement');
                      NavigatorUtils.push(
                          context,
                          WebViewPageRoute(
                              title: title,
                              url: url,
                              token: null,
                              initialCookies: const []));
                    },
                            style: const TextStyle(
                                color: AppColors.linkText, fontSize: 12)))
                  ]))),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                child: const SelectableText(
                    "TOPGAMERS TECHNOLOGY(THAILAND) COMPANY LIMITED",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColors.unselectedText, fontSize: 12)),
              ),
              // Container(
              //   width: double.infinity,
              //   margin: EdgeInsets.only(bottom: 20),
              //   child: SelectableText("2021 vs-n.cn All rights reserved.",
              //       textAlign: TextAlign.center,
              //       style: TextStyle(color: AppColors.color000)),
              // )
            ])),
      ),
    );
  }
}
