part of requirement_checker;

/// 条件检查处理。
/// Result表示处理结果
abstract class RequirementItemProcessor<Result> {
  /// 判断是否可以处理指定的item
  bool canProcess({required RequirementItem item});

  /// 该校验任务是否耗时。基于网络请求的认为耗时。
  bool get isHeavy;

  /// 验证过程. 匹配是否满足该类校验的条目。
  /// 如：[AccountProcessor]表示校验用户是否被封禁，其返回true代表真的被封禁了。
  /// 网络校验：在没有获取到数据默认成功
  Future<bool> match({Response<dynamic>? response});

  /// 处理过程
  Future<Result> process(BuildContext context);
}
