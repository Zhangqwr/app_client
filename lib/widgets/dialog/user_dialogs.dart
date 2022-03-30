import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

import '../../routes/route_name.dart';

/// 用户封禁 弹窗
Future<bool?> presentAccountForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  const content = "检测到您绑定的Steam账号暂不能交易，无法使用购买、上架、求购、供应功能";
  return AppDialog<bool?>(
    title: title ?? '账号封禁',
    content: allowed != null
        ? content + '。\n\n解封日期：{${allowed.formattedByYYYYMMDDHHMMSS}}'
        : content,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}

/// 购买能力封禁 弹窗
Future<DialogPopValue?> presentBuyForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<DialogPopValue>(
    title: title ?? '账号封禁',
    content: '检测到您的账号已违规，以封禁购买功能，请稍后再试！',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        title: '查看帮助',
        onTap: () {
          Navigator.pop(
              context, DialogPopValueNavigate(routeName: RouteName.helpCenter));
          context.router.pushNamed(RouteName.helpCenter);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context, DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}

/// 店铺封禁 弹窗
Future<bool?> presentShopForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<bool?>(
    title: title ?? '店铺封禁',
    content: allowed != null
        ? '您的店铺因违规被封禁！解封日期：{${allowed.toLocal().toString()}。'
        : '您的店铺因违规被封禁！',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}

/// 购买能力封禁 弹窗
Future<DialogPopValue?> presentOfferForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? '供应封禁',
    content: '检测到您的账号已违规，已封禁供应功能，请稍后再试！',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        title: '查看帮助',
        onTap: () {
          Navigator.pop(
              context, DialogPopValueNavigate(routeName: RouteName.helpCenter));
          context.router.pushNamed(RouteName.helpCenter);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context, DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}
