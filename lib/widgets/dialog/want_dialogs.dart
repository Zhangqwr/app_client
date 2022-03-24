import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:flutter/cupertino.dart';

import 'app_dialog.dart';

/// 一个饰品太多求购
presentAccessoryTooMuchWantDialog(BuildContext context) {
  AppDialog(
    title: '发起求购失败',
    contentWidgets: [
      const Center(
        child: Text(
          '饰品最多存在一个求购订单，请先终止后再发起新的求购订单。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
      AppDialogAction.confirm(
        title: S.current.lookWant,
        onTap: () {
          Navigator.of(context).pop();
          context.router.pushNamed(RouteName.myWantTabs);
        },
      ),
    ],
  ).present(context);
}
