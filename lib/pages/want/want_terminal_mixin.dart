import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/terminal_want_dialog.dart';
import 'package:cs2go_app/dialogs/terminal_want_fail_dialog.dart';
import 'package:cs2go_app/events/want_terminal_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

/// 终止求购求购相关逻辑
mixin WantTerminalMixin<T extends StatefulWidget> on State<T> {
  /// 终止求购
  /// item 求购对象
  Future<bool> terminalWant(
    Wanted item, {
    bool popWhenSuccess = true,
  }) async {
    final confirm = await presentTerminalWantDialog(
      context,
      total: item.totalNum ?? 0,
      finished: item.finishNum ?? 0,
      money: item.localUnitPrice.toDouble() * item.remainNum!.toInt(),
    );
    if (confirm == null || confirm == false) {
      return false;
    }
    context.showLoading();
    try {
      final resp =
          await BaseNetWork.instance.openapi.getWantedApi().cancelWanted(
                wantedCancelParams:
                    WantedCancelParams((b) => b..wantedId = item.id),
              );
      context.hideLoading();
      if (resp.data!.data != true) {
        await presentTerminalWantFailDialog(context);
        return false;
      }

      toastInfo(S.of(context).wantHadEndBalanceHadThaw);
      eventBusUtil.emit(WantTerminalEvent());
      if (popWhenSuccess) {
        context.router.pop();
      }
      return true;
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
      return false;
    }
  }
}
