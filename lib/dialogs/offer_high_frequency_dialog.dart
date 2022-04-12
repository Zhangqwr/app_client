import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 报价频繁弹窗
Future<bool?> presentOfferHighFrequencyDialog(BuildContext context,
    {String? title}) {
  return AppDialog<bool?>(
    title: title ?? S.current.buyError,
    contentWidgets: [
      Center(
        child: Text(
          S.current.sendTradeFrequentlyPleaseTryAgainLater,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop(true);
        },
      ),
    ],
  ).present(context);
}
