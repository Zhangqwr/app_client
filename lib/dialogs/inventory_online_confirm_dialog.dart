import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';

/// 确认价格预览弹窗
presentInventoryOnlineConfirmDialog(
  BuildContext context, {
  String? title,
  required List<ModifyPriceStockDate> items,
  required BehaviorSubject<bool> cancelEnabled,
  required BehaviorSubject<Widget> confirmContent,
  required VoidCallback onConfirm,
}) {
  AppDialog(
    barrierDismissible: false,
    title: title ?? S.current.toTheShelvesConfirm,
    contentWidgets: [
      AppDialogStatisticItem(
          title: S.current.number,
          detail: '{${items.length}} ${S.current.piece}'),
      AppDialogStatisticItem(
          title:
              '${S.current.serviceCharge}（${ConfigStore.instance.sellRateByPercent}）',
          detail:
              '{${Calculator.calcSellFee(items.map((e) => e.offer!).toList(growable: false)).stringValue.insertSymbolAtStart()}}'),
      AppDialogStatisticItem(
          title: S.current.realIncome,
          detail:
              '{${Calculator.calcSellEarnings(items.map((e) => e.offer!).toList(growable: false)).stringValue.insertSymbolAtStart()}}'),
    ],
    actions: [
      AppDialogAction.cancel(
        enabled: cancelEnabled,
        onTap: () {
          Navigator.pop(context);
        },
      ),
      AppDialogAction.confirm(
        dynamicContent: confirmContent,
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
