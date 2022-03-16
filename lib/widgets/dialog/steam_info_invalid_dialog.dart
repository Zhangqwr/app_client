import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

presentSteamApiKeyInvalidDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam API KEY}失效，请重新设置。',
    delayed: AppDialog.defaultDelay,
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

presentSteamTradeURLInvalidDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam 交易链接}失效，请重新设置。',
    delayed: AppDialog.defaultDelay,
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

presentSteamInventoryDialog(BuildContext context, {String? title}) {
  return AppDialog(
    title: title ?? 'Steam信息丢失',
    content: '{Steam 库存未公开}，请前往公开。',
    delayed: AppDialog.defaultDelay,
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
