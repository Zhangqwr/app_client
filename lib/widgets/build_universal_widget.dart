import 'package:badges/badges.dart' as VendorUI;
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/*
创建通用的小组件
 */

/*
创建导航栏右侧消息按钮
 */
Widget buildAppBarActionBtnMessage(BuildContext context) {
  return Consumer<UserModel>(
    builder: (
      context,
      value,
      child,
    ) {
      return SizedBox(
        width: 40,
        child: IconButton(
          // padding: EdgeInsets.zero,
          padding: const EdgeInsets.only(right: Dimens.screenPadding),
          onPressed: () {
            eventBusUtil.emit(HiddenOverlayEvent());
            NavigatorUtils.pushRoute(context, MessagesPageRoute());
          },
          icon: VendorUI.Badge(
            showBadge: value.unreadMessageCount > 0,
            toAnimate: false,
            shape: VendorUI.BadgeShape.square,
            position: VendorUI.BadgePosition.topEnd(top: -4, end: -2),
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
              IconNames.icon_xiaoxi,
              size: 20,
            ),
          ),
        ),
      );
    },
  );
}

Widget buildAppBarActionBtnOffer(BuildContext context) {
  return Consumer<UserModel>(
    builder: (
      context,
      value,
      child,
    ) {
      return SizedBox(
        width: 40,
        child: IconButton(
          // padding: EdgeInsets.zero,
          padding: const EdgeInsets.only(right: Dimens.screenPadding),
          onPressed: () {
            NavigatorUtils.push(
                context, const TransactionQuotationAssistantPageRoute());
          },
          icon: VendorUI.Badge(
            showBadge: value.unhandleTradeOffer > 0,
            toAnimate: false,
            shape: VendorUI.BadgeShape.square,
            position: VendorUI.BadgePosition.topEnd(top: -4, end: -2),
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
              IconNames.icon_assistant,
              size: 20,
            ),
          ),
        ),
      );
    },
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
        NavigatorUtils.pushNamed(context, SettingRouteNames.mySetting);
      },
      icon: IconFont(
        IconNames.icon_shezhi,
        size: 20,
      ),
    ),
  );
}
