part of requirement_checker;

/// 条件检查处理。
/// Result表示处理结构
abstract class RequirementItemProcessor<Result> {
  /// 判断是否可以处理指定的item
  bool canProcess({required RequirementItem item});

  /// 该校验任务是否耗时
  bool get isHeavy;

  /// 验证过程. 返回true表示验证通过，状态正常。
  /// 网络校验：在没有获取到数据默认成功
  Future<bool> validate({Response<dynamic>? response});

  /// 处理过程
  Future<Result> process(BuildContext context);
}
