import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 余额不足弹窗
Future<DialogPopValue?> presentBalanceDeficientDialog(BuildContext context) {
  return AppDialog<DialogPopValue?>(
    title: '余额不足',
    contentWidgets: [
      const Center(
        child: Text(
          '操作失败，账号余额不足，请前往充值。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.of(context).pop(DialogPopValueOk());
        },
      ),
      AppDialogAction.confirm(
        title: '前往充值',
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: RouteName.myWallet));
          context.router.pushNamed(RouteName.myWallet);
        },
      ),
    ],
  ).present(context);
}
