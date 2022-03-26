import 'package:flutter/cupertino.dart';

/// 处理器
abstract class RequirementHandler<Result> {
  Future<Result> handle(BuildContext context);
}
