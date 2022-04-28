import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 确认供应的弹窗
Future<bool?> presentWantOfferConfirmDialog(BuildContext context,
    {required List<SteamInventoryWrapper> selected}) {
  return AppDialog<bool?>(
    barrierDismissible: false,
    title: S.current.confirmProvide,
    delayed: AppDialog.defaultDelay,
    contentWidgets: [
      AppDialogStatisticItem(
        title: S.current.number,
        detail: '{${selected.length}} ${S.current.piece}',
      ),
      AppDialogStatisticItem(
        title:
            '${S.current.serviceCharge}（${ConfigStore.instance.sellRateByPercent}）',
        detail:
            '{${Calculator.calcSellFee(selected.map((e) => e.price).toList()).stringValue.insertSymbolAtStart()}}',
      ),
      AppDialogStatisticItem(
        title: S.current.realIncome,
        detail:
            '{${Calculator.calcSellEarnings(selected.map((e) => e.price).toList()).stringValue.insertSymbolAtStart()}}',
      ),
    ],
    actions: [
      AppDialogAction.cancel(
        title: S.current.commonBtnTitleCancel,
        onTap: () {
          Navigator.pop(context, false);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.confirmProvide,
        onTap: () {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}
