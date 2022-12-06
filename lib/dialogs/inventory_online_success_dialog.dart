import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/utils/perm_util.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 上架成功弹窗
Future<bool?> presentInventoryOnlineSuccessDialog(
  BuildContext context, {
  required int successCount,
  required List<ModifyPriceStockDate> items,
}) async {
  final result = await AppDialog<bool>(
    title: S.current.toTheShelves,
    content: items.length != successCount
        ? S.current.toTheShelvesResultNumberNotice(
            successCount, (items.length - successCount))
        : S.current.onSelling +
            ' {$successCount} ' +
            S.current.piece +
            "\n" +
            S.current.youShouldResponseInTimeAfterBuy(
              " {${ConfigStore.instance.sendDeadlineByHour}} ",
            ),
    delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.close,
        onTap: () => Navigator.pop(context),
      )
    ],
  ).present(context);
  // 没有打开通知权限，引导打开
  await PermUtil.guideOpenNoticeByReject(context);
  return result;
}
