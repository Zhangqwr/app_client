import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

/// 显示服务器信息弹窗
Future<bool?> presentServerResponseMessageDialog(
  BuildContext context,
  Response<dynamic>? response, {
  String? title,
}) {
  final message = response?.serverMessage() ?? S.current.unknownError;
  return AppDialog<bool>(
    title: title ?? S.current.notification,
    content: message,
    actions: [
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () {
          AppDialog.dismiss(context, true);
        },
      ),
    ],
  ).present(context);
}
