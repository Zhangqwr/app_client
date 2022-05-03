import 'dart:convert';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';
import 'package:auto_route/auto_route.dart';

/// prompt pay页面
class PromptPayPage extends StatefulWidget {
  const PromptPayPage(
      @QueryParam("qrcode") this.qrcode,
      @QueryParam("orderId") this.orderId,
      {Key? key}) : super(key: key);

  final String? qrcode;
  final String? orderId;

  @override
  _PromptPayPageState createState() => _PromptPayPageState();
}

class _PromptPayPageState extends State<PromptPayPage> {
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
      "Prompt Pay",
      context,
      SafeArea(
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              Expanded(
                  child: Column(children: [
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 20),
                      child: SelectableText("支付剩余时间  14:27",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 0),
                      child: SelectableText("10".insertSymbolAtStart(),
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black, fontSize: 40)),
                    ),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 0),
              child: SelectableText("总支付 ¥10\n（活动期间，暂免手续费）",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
            ),
                Container(
                  width: 200,
                  margin: const EdgeInsets.only(top: 20),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10), //圆角度数
                      child: Image.memory(
                        const Base64Decoder().convert(widget.qrcode!.split(',')[1]),
                        width: 200,
                        height: 200,
                      )),
                ),

                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: SelectableText("（请截图后前往支付，有效期15min）promptPayTip",
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.black)),
                ),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 20),
                  child: SelectableText("什么是whatIs prompt pay ？",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black)),
                )
              ])),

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
