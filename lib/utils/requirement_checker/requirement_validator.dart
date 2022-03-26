import 'dart:async';

/// 验证器
abstract class RequirementValidator<Result> {
  Future<Result> validate();
}
