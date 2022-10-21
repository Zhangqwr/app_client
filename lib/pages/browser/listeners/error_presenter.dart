import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 处理加载出错的情况。显示错误视图
class ErrorPresenter extends BrowserListener {
  bool _presenting = false;

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    if (!_presenting) {
      _presenting = true;
      await AppDialog(
        content: S.current.pageErrorRetryOrNot,
        actions: [
          AppDialogAction.cancel(
            onTap: () {
              _presenting = false;
              AppDialog.dismiss(state.context);
              state.context.router.pop();
            },
          ),
          AppDialogAction.confirm(
            onTap: () {
              _presenting = false;
              AppDialog.dismiss(state.context);
              controller.reload();
            },
          )
        ],
      ).present(state.context);
    }
    super.onWebViewError(controller, error, state);
  }
}
