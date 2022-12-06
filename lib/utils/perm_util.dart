import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

/// 权限申请相关方法
class PermUtil {
  /// 存储权限申请
  static Future<bool> storagePerm() async {
    PermissionStatus status = await Permission.storage.status;
    if (status != PermissionStatus.granted) {
      final statuses = await [Permission.storage].request();
      return statuses[Permission.storage] == PermissionStatus.granted;
    }
    return true;
  }

  /// 相册权限申请
  static Future<bool> cameraPerm() async {
    PermissionStatus status = await Permission.camera.status;
    if (status != PermissionStatus.granted) {
      final statuses = await [Permission.camera].request(); // 请求权限
      return statuses[Permission.camera] == PermissionStatus.granted;
    }
    return true;
  }

  /// 如果拒绝了通知权限，那么引导打开(打开引导弹窗时会返回true，否则返回false)
  static Future<bool> guideOpenNoticeByReject(BuildContext context) async {
    Permission permission = Permission.notification;
    PermissionStatus status = await permission.status;
    if (status != PermissionStatus.granted) {
      status = await permission.request();
    }
    if (status != PermissionStatus.granted) {
      AppDialog<bool>(
        barrierDismissible: false,
        title: S.current.tradeNoticePush,
        content: S.current.guideOpenNoticeByReject,
        actions: [
          AppDialogAction.cancel(
            onTap: () {
              AppDialog.dismiss(context, false);
            },
          ),
          AppDialogAction.confirm(
            title: S.current.settingNow,
            onTap: () {
              openAppSettings();
              AppDialog.dismiss(context, true);
            },
          ),
        ],
      ).present(context);
      return false;
    }
    return true;
  }
}
