

enum PageNameEnum {
  /// 个人中心
  mySelf,
  /// 库存
  myInventory,
  /// 售卖页
  mySelling,
}


extension PageNameEnumExtension on PageNameEnum {
  /*
  根据状态码获取购买记录的筛选项标题（对应有特殊显示可以针对处理）
  status 状态码
  seller 是否是卖家（如果不是买家就是卖家，个别情况展示有区别）
   */
  static String getFilterTitleByCode(PageNameEnum status) {
    String name = '';

    // 购买记录筛选项 状态码为none时表示全部
    switch (status) {
      case PageNameEnum.mySelf:
        name = '我的';
        break;
      case PageNameEnum.myInventory:
        name = '库存';
        break;
      case PageNameEnum.mySelling:
        name = '售卖页';
        break;
    }
    return name;
  }
}