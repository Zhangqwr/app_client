import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

presentInventoryOnlineFailDialog(BuildContext context) {
  return AppDialog(content: '上架失败，请重试！', actions: [
    AppDialogAction.confirm(
      onTap: () {
        AppDialog.dismissOf(context);
      },
    )
  ]).present(context);
}
