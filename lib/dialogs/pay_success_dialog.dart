import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 支付成功后的弹窗
presentPaySuccessDialog(BuildContext context, {VoidCallback? onConfirm}) {
  AppDialog.successful(
    title: S.current.paymentSuccessful,
    contentWidgets: [
      Center(
        child: Text(
          S.current.paySucSendOfferNotice,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: S.current.sendTradeOffer,
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
