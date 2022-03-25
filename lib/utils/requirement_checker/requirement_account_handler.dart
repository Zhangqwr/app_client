import 'package:cs2go_app/utils/requirement_checker/requirement_handler.dart';
import 'package:cs2go_app/widgets/dialog/user_dialogs.dart';
import 'package:flutter/cupertino.dart';

/// 账号封禁处理器。
/// 点击按钮，返回true
/// 点击背景，返回null
class RequirementAccountHandler implements RequirementHandler<bool?> {
  @override
  Future<bool?> handle(BuildContext context) {
    return presentAccountForbiddenDialog(context);
  }
}
