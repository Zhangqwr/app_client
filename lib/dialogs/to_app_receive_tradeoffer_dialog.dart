import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher_string.dart';

Future<bool?> presentToAppReceiveTradeOfferDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: S.current.responseOffer,
    content: S.current.pleaseResponseTradeOfferInApp,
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
