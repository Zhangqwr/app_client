import 'package:badges/badges.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';

/*
创建通用的小组件
 */

/*
创建导航栏右侧消息按钮
 */
Widget buildAppBarActionBtnMessage(BuildContext context) {
  return IconButton(
      onPressed: () {
        NavigatorUtils.pushRoute(context, MessagesPageRoute());
      },
      icon: Badge(
        toAnimate: false,
        shape: BadgeShape.square,
        borderRadius: BorderRadius.circular(9),
        // position: BadgePosition.topEnd(top: -12, end: -20),
        padding: const EdgeInsets.all(3),
        badgeContent: const Text(
          '99+',
          style: TextStyle(
              color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
        ),
        child: IconFont(
          IconNames.icon_news,
          size: 18,
        ),
      ));
}

/*
创建导航栏右报价助手按钮
 */
Widget buildAppBarActionBtnOffer(BuildContext context) {
  return IconButton(
    icon: IconFont(
      IconNames.icon_assistant,
      size: 18,
    ),
    onPressed: () {
      NavigatorUtils.push(
          context, const TransactionQuotationAssistantPageRoute());
    },
  );
}
