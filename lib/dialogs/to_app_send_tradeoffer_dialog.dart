import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher_string.dart';

Future<bool?> presentToAppSendTradeOfferDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: S.current.sendTradeOffer,
    content: S.current.pleaseSendTradeOfferInApp,
    barrierDismissible: false,
    actions: [
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () {
          Navigator.pop(context, true);
          launchUrlString(Env.envConfig.webBaseUrl);
        },
      ),
    ],
  ).present(context);
}
