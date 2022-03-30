import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 一个饰品太多求购
Future<DialogPopValue?> presentAccessoryTooMuchWantDialog(
    BuildContext context) {
  return AppDialog<DialogPopValue?>(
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
          Navigator.of(context).pop(DialogPopValueOk());
        },
      ),
      AppDialogAction.confirm(
        title: S.current.lookWant,
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: RouteName.myWantTabs));
          context.router.pushNamed(RouteName.myWantTabs);
        },
      ),
    ],
  ).present(context);
}
