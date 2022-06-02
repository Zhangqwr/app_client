// import 'dart:convert';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
// import 'package:cs2go_app/models/view_model/user_model.dart';
// import 'package:cs2go_app/pages/browser/steam_webview_page.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
// import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
// import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:flutter/material.dart';
import 'package:popover/popover.dart';
// import 'package:provider/provider.dart';
// import 'package:webview_flutter/platform_interface.dart';

class MoreOptions extends StatefulWidget {
  const MoreOptions({Key? key, required this.marketHashName}) : super(key: key);

  final String marketHashName;

  @override
  _MoreOptionsState createState() => _MoreOptionsState();
}

class _MoreOptionsState extends State<MoreOptions> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: GestureDetector(
        child: Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 15),
          child: IconFont(
            IconNames.icon_more_2,
            size: 20,
            color: '#FFFFFF',
          ),
        ),
        onTap: () {
          showPopover(
            context: context,
            barrierDismissible: true,
            transitionDuration: const Duration(milliseconds: 150),
            bodyBuilder: (context) => ListItems(),
            direction: PopoverDirection.bottom,
            width: 271.customFit,
            height: 158.customFit,
            arrowHeight: 15.customFit,
            arrowWidth: 20.customFit,
            radius: 0,
          );
        },
      ),
    );
  }

  Widget ListItems() {
    return ListView(
      padding: const EdgeInsets.all(11.5),
      children: [
        InkWell(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 2,
                ),
                child: IconFont(
                  IconNames.icon_steam,
                  size: 30.customFit,
                  color: '#333333',
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 9,
                ),
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: 22.customFit,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.fromHex('#E9E9E9'), //边框颜色
                      ),
                    ),
                  ),
                  child: Text(S.current.goSteam),
                ),
              )
            ],
          ),
          onTap: () async {
            final url =
                "https://steamcommunity.com/market/listings/730/${Uri.encodeFull(widget.marketHashName)}";
            NavigatorUtils.push(
              context,
              BrowserPageRoute(
                title: S.current.steamMarket,
                url: url,
              ),
            );
            // 关闭弹框
            Navigator.of(context).pop();
          },
        ),
        InkWell(
          child: Padding(
            padding: EdgeInsets.only(
              top: 18.customFit,
            ),
            child: Row(
              children: [
                IconFont(
                  IconNames.icon_help,
                  size: 30.customFit,
                  color: '#333333',
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 9,
                  ),
                  child: Text(S.current.help.toString()),
                )
              ],
            ),
          ),
          onTap: () {
            // NavigatorUtils.push(
            //   context,
            //   BrowserPageRoute(
            //     url: 'http://localhost:4399/help_center',
            //   ),
            // );
            NavigatorUtils.turnToHelpCenter(context);
            // 关闭弹框
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
