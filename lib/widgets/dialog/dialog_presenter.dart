import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// steam api key 失效弹窗
presentSteamApiKeyInvalidDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam API KEY}失效，请重新设置。',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context);
          context.router.pushNamed(RouteName.steamSettings);
        },
      ),
    ],
  ).present(context);
}

/// steam 交易链接 失效弹窗
presentSteamTradeURLInvalidDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam 交易链接}失效，请重新设置。',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context);
          context.router.pushNamed(RouteName.steamSettings);
        },
      ),
    ],
  ).present(context);
}

/// steam 库存未公开 弹窗
presentSteamInventoryDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam 库存未公开}，请前往公开。',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context);
          context.router.pushNamed(RouteName.steamSettings);
        },
      ),
    ],
  ).present(context);
}

/// steam cookie过期 弹窗
presentSteamCookieInvalidDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam 登陆已过期}，请重新登陆。',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context);

          /// TODO: 跳转webview登陆steam，更新cookie
          String title = Uri.encodeComponent("cs2go");
          NavigatorUtils.push(
            context,
            WebViewPageRoute(
                title: title,
                url: SteamLink.steamWebLogin,
                token: null,
                initialCookies: SteamUtils.getSteamCookies()),
          );
        },
      ),
    ],
  ).present(context);
}

/// 用户封禁 弹窗
presentAccountForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog(
    title: title ?? '账户封禁',
    content: allowed != null
        ? '您的账户因违规被封禁！解封日期：{${allowed.toLocal().toString()}。'
        : '您的账户因违规被封禁！',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context);
        },
      ),
    ],
  ).present(context);
}

/// 用户封禁 弹窗
presentShopForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog(
    title: title ?? '店铺封禁',
    content: allowed != null
        ? '您的店铺因违规被封禁！解封日期：{${allowed.toLocal().toString()}。'
        : '您的店铺因违规被封禁！',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context);
        },
      ),
    ],
  ).present(context);
}
