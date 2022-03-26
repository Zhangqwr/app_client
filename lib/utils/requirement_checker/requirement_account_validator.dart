import 'dart:async';

import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_validator.dart';

/// 账号封禁验证器
class RequirementAccountValidator implements RequirementValidator<bool> {
  @override
  Future<bool> validate() async {
    final user = defaultUserModel.user;
    return user != null && user.state == 0;
  }
}
