import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 店铺封禁 弹窗
Future<bool?> presentShopForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<bool?>(
    title: title ?? S.current.shopForbidden,
    content: S.current.shopForbiddenGoodsInvisibleAndCannotSell +
        (allowed != null
            ? '\n' +
                S.current.openDate +
                '：${allowed.formattedByYYYYMMDDHHMMSS}'
            : ''),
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
