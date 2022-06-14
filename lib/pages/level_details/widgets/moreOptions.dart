// import 'dart:convert';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';
import 'package:popover/popover.dart';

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
            arrowHeight: 15.customFit,
            arrowWidth: 20.customFit,
            radius: 6.customFit,
          );
        },
      ),
    );
  }

  Widget ListItems() {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextButton.icon(
                icon: IconFont(
                  IconNames.icon_steam,
                  size: 30.customFit,
                  color: '#333333',
                ),
                label: Text(
                  S.current.goSteam,
                  style: TextStyle(color: AppColors.color000),
                ),
                onPressed: () {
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
              TextButton.icon(
                icon: IconFont(
                  IconNames.icon_help,
                  size: 30.customFit,
                  color: '#333333',
                ),
                label: Container(
                  width: 200.customFit,
                  child: Text(
                    S.current.help,
                    style: TextStyle(color: AppColors.color000),
                  ),
                ),
                onPressed: () {
                  NavigatorUtils.turnToHelpCenter(context);
                  // 关闭弹框
                  Navigator.of(context).pop();
                },
              ),
            ]));
  }
}
