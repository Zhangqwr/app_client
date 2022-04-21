enum PageNameEnum {
  /// 个人中心
  mySelf,

  /// 库存
  myInventory,

  /// 售卖页
  mySelling,

  /// 单类物品
  spuDetail,

  /// 单个物品详情页
  skuDetail,

  /// 求购页面
  wantPage,

  /// 发起求购页面
  wantLaunchPage,

  /// 正在求购Tag页面
  wantingTabPage,

  /// 求购记录Tag页面
  wantLogTabPage,

  /// 发起求购Tag页面
  wantLaunchTabPage,

  /// 商城首页
  marketHome,

  /// 商城类型页面
  marketTypeDetail,

  /// 搜索页面
  searchIndex,

  /// 购买订单
  buyOrder,

  /// 等待支付
  waitPay,

  /// 待收货
  waitReceive,

  /// 等待报价
  waitOffer,

  /// 出售订单
  sellingOrder,

  /// 待发货
  waitSend,
}

extension PageNameEnumExtension on PageNameEnum {
  /*
  根据状态码获取购买记录的筛选项标题（对应有特殊显示可以针对处理）
  status 状态码
  seller 是否是卖家（如果不是买家就是卖家，个别情况展示有区别）
   */
  static String getPageNameByCode(PageNameEnum? status) {
    String name = '';

    if (status != null) {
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
        case PageNameEnum.spuDetail:
          name = '在售页';
          break;
        case PageNameEnum.skuDetail:
          name = '物品详情';
          break;
        case PageNameEnum.wantPage:
          name = '求购';
          break;
        case PageNameEnum.wantLaunchPage:
          name = '发起求购';
          break;
        case PageNameEnum.marketHome:
          name = '商城首页';
          break;
        case PageNameEnum.marketTypeDetail:
          name = '类型页';
          break;
        case PageNameEnum.searchIndex:
          name = '搜索页';
          break;
        case PageNameEnum.wantingTabPage:
          name = '正在求购Tab页';
          break;
        case PageNameEnum.wantLogTabPage:
          name = '求购记录Tab页';
          break;
        case PageNameEnum.wantLaunchTabPage:
          name = '发起求购Tab页';
          break;
        case PageNameEnum.buyOrder:
          name = '购买订单';
          break;
        case PageNameEnum.waitPay:
          name = '等待支付';
          break;
        case PageNameEnum.waitReceive:
          name = '待收货';
          break;
        case PageNameEnum.waitOffer:
          name = '等待报价';
          break;
        case PageNameEnum.sellingOrder:
          name = '出售订单';
          break;
        case PageNameEnum.waitSend:
          name = '待发货';
          break;
      }
    }

    return name;
  }
}
