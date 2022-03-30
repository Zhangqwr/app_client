import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 库存上限
Future<bool?> presentInventoryFullDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: '库存上限',
    contentWidgets: [
      const Center(
        child: Text(
          'steam csgo库存已达上限，请先清理库存后再进行购买。（清理后请前往饰品上架页面刷新库存）',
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
