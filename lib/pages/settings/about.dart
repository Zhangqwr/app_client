import 'dart:io';

import 'package:badges/badges.dart';
import 'package:cs2go_app/constants/agreement.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/app_update.dart';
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

  /// 有无新版本提示
  bool isNewVersion = false;

  Future<String> getVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      versionText =
          "Version " + packageInfo.version + "（${packageInfo.buildNumber}）";

      if ((packageInfo.version == ConfigStore.instance.androidLatestVersion) &&
          Platform.isAndroid) {
        isNewVersion = false;
      } else if ((packageInfo.version ==
              ConfigStore.instance.iosLatestVersion) &&
          Platform.isIOS) {
        isNewVersion = false;
      } else {
        isNewVersion = true;
      }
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
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      margin: const EdgeInsets.only(top: 50),
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(10), //圆角度数
                          child: Image(
                            image: Assets.images.logo.toImageProvider,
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
                    Gaps.vGap8,
                    Container(
                        width: double.infinity,
                        margin:
                            const EdgeInsets.only(top: 20, left: 13, right: 13),
                        child: Column(
                          children: [
                            // 分割线
                            const Divider(
                                height: 35,
                                thickness: 1,
                                color: AppColors.listingSplit),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(S.current.currentVersionNumber,
                                    style: TextStyle(
                                        color: Color(0xff333333),
                                        fontSize: 16)),
                                Text(
                                    Platform.isAndroid
                                        ? ConfigStore
                                            .instance.androidLatestVersion
                                        : ConfigStore.instance.iosLatestVersion,
                                    style: TextStyle(
                                        color: Color(0xff666666), fontSize: 16))
                              ],
                            ),
                            const Divider(
                                height: 35,
                                thickness: 1,
                                color: AppColors.listingSplit),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(S.current.newEditionUpdateText,
                                    style: TextStyle(
                                        color: Color(0xff333333),
                                        fontSize: 16)),
                                InkWell(
                                  child: Row(
                                    children: [
                                      Badge(
                                        showBadge: isNewVersion,
                                        // 隐藏红点提示
                                        position: BadgePosition.topEnd(
                                            top: -12, end: -10),
                                        elevation: 0,
                                        padding: const EdgeInsets.all(4.0),
                                        badgeContent: Text(''),
                                        child: Text(
                                          isNewVersion
                                              ? S.current.newVersion
                                              : S.current.oldVersion,
                                          style: TextStyle(
                                            color: Color(0xff666666),
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),

                                      /// 无新版时可隐藏右箭头 icon
                                      if (isNewVersion)
                                        Container(
                                          margin:
                                              const EdgeInsets.only(left: 10),
                                          child: Icon(Icons.arrow_forward_ios,
                                              color: AppColors.color666,
                                              size: 13),
                                        ),
                                    ],
                                  ),
                                  onTap: () {
                                    if (isNewVersion) {
                                      appUpdate();
                                    }
                                  },
                                )
                              ],
                            ),
                            const Divider(
                                height: 35,
                                thickness: 1,
                                color: AppColors.listingSplit),
                          ],
                        )),
                    // Container(
                    //   width: double.infinity,
                    //   margin: EdgeInsets.only(top: 20),
                    //   child: SelectableText("https://www.vs-n.cn",
                    //       textAlign: TextAlign.center,
                    //       style: TextStyle(color: Colors.white)),
                    // )
                  ],
                ),
              ),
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
                        String title = S.current.userAgreement;
                        String url = AgreementUrl.user.url;
                        NavigatorUtils.push(
                          context,
                          BrowserPageRoute(
                            url: url,
                            title: title,
                          ),
                        );
                      },
                          style: const TextStyle(
                              color: AppColors.linkText, fontSize: 12)),
                    ),
                    WidgetSpan(
                        child: SelectableText('《${S.current.privacyAgreement}》',
                            textAlign: TextAlign.center, onTap: () {
                      EventTrackerSetting.clickAboutAgreementUrl(
                          'privacy_agreement');
                      String title = S.current.privacyAgreement;
                      String url = AgreementUrl.privacy.url;
                      NavigatorUtils.push(
                        context,
                        BrowserPageRoute(
                          url: url,
                          title: title,
                        ),
                      );
                    },
                            style: const TextStyle(
                                color: AppColors.linkText, fontSize: 12))),
                    WidgetSpan(
                        child: SelectableText('《${S.current.cookieClause}》',
                            textAlign: TextAlign.center, onTap: () {
                      EventTrackerSetting.clickAboutAgreementUrl(
                          'cookie_clause');
                      String title = S.current.cookieClause;
                      String url = AgreementUrl.cookie.url;
                      NavigatorUtils.push(
                        context,
                        BrowserPageRoute(
                          url: url,
                          title: title,
                        ),
                      );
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
