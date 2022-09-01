import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher_string.dart';

Future<bool?> presentDownloadAppDialog(
  BuildContext context, {
  String? title,
  String? content,
}) {
  return AppDialog<bool>(
    title: title ?? S.current.appDownload,
    content: content ?? S.current.pleaseDownloadAppToRevealOrders,
    actions: [
      AppDialogAction.border(
        title: S.current.havingDownload,
        onTap: () {
          AppDialog.dismiss(context, true);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.downloadNow,
        onTap: () {
          AppDialog.dismiss(context, true);
          launchUrlString(Env.envConfig.webBaseUrl);
        },
      ),
    ],
  ).present(context);
}
