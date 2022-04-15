import 'package:badges/badges.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/material.dart';

/*
创建通用的小组件
 */

/*
创建导航栏右侧消息按钮
 */
Widget buildAppBarActionBtnMessage(BuildContext context) {
  return SizedBox(
    width: 40,
    child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {
          eventBusUtil.emit(HiddenOverlayEvent());
          NavigatorUtils.pushRoute(context, MessagesPageRoute());
        },
        icon: Badge(
          toAnimate: false,
          shape: BadgeShape.square,
          position: BadgePosition.topEnd(top: -4, end: -2),
          elevation: 0,
          borderRadius: BorderRadius.circular(9),
          // position: BadgePosition.topEnd(top: -12, end: -20),
          padding: const EdgeInsets.all(3),
          // badgeContent: const Text(
          //   '99+',
          //   style: TextStyle(
          //       color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          // ),
          child: IconFont(
            IconNames.icon_news,
            size: 20,
          ),
        )),
  );
}

/*
创建导航栏右侧报价助手按钮
 */
Widget buildAppBarActionBtnOffer(BuildContext context) {
  return SizedBox(
    width: 40,
    child: IconButton(
      padding: EdgeInsets.zero,
      icon: IconFont(
        IconNames.icon_assistant,
        size: 18,
      ),
      onPressed: () {
        NavigatorUtils.push(
            context, const TransactionQuotationAssistantPageRoute());
      },
    ),
  );
}

/*
创建导航栏右侧设置按钮
 */
Widget buildAppBarActionSet(BuildContext context) {
  return SizedBox(
    width: 40,
    child: IconButton(
      onPressed: () {
        NavigatorUtils.pushNamed(context, RouteName.mySettings);
      },
      icon: IconFont(
        IconNames.icon_a_setup,
        size: 18,
      ),
    ),
  );
}
