import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routers_want.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 一个饰品太多求购
Future<DialogPopValue?> presentAccessoryTooMuchWantDialog(
    BuildContext context) {
  return AppDialog<DialogPopValue?>(
    title: '${S.current.wantLaunch}${S.current.fail}',
    contentWidgets: [
      Center(
        child: Text(
          S.current.accessoryWantingPleaseTerminalIt,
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
          Navigator.of(context).pop(
              DialogPopValueNavigate(routeName: WantRoutesName.myWantTabs));
          context.router.pushNamed(WantRoutesName.myWantTabs);
        },
      ),
    ],
  ).present(context);
}
