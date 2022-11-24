// 路由页面名称
class RouteName {
  /// 跟路径
  static const String root = "/";

  /// 4个tab中的主页
  static const String homeTab = "root-tabs-home";

  /// 4个tab中的商城
  static const String mallTab = "root-tabs-mall";

  /// 4个tab中的库存
  static const String inventoryTab = "root-tabs-inventory";

  /// 4个tab中的我的
  static const String myselfTab = "root-tabs-myself";

  /// web view
  static const String steamWebViewPage = '/steamWebView';
  static const String invisibleSteamWebViewPage = '/invisibleSteamWebView';
  static const String commonWebViewPage = '/commonWebView';
  static const String invisiblePaySolutionWebViewPage =
      '/invisiblePaySolutionWebView';
  static const String invisiblePaySolutionTrueMoneyWebViewPage =
      '/invisiblePaySolutionTrueMoneyWebView';

  /// app主页
  static const String appMain = '/main';

  /// 闪屏页
  static const String splashPage = '/splashPage';

  /// 登录页
  static const String login = '/login';

  /// 注册页
  static const String signup = '/signup';

  /// steam注册后设置页
  static const String steamInfo = '/register/steam_config';

  /// 更新steam交易链接
  static const String steamUpdateTradeOffer = "/steam/update_trade_offer_link";

  /// 更新steam api key
  static const String steamUpdateApiKey = "/steam/update_api";

  /// 更新steam api key
  static const String steamUpdateInventoryPublic = "/steam/update_inventory";

  /// 更新steam cookie
  static const String steamUpdateCookie = "/steam/update_cookie";

  /// 注册后引导页1
  static const String guideOne = '/guide/transaction/first';

  /// 注册后引导页2
  static const String guideTwo = '/guide/transaction/second';

  /// 登录验证码
  static const String verifyCode = '/verify_code';

  /// 报价助手
  static const String transactionQuotationAssistant =
      '/tool/transactionQuotationAssistant';

  // 专题相关界面

  /// 趋势排行
  static const String trendRank = '/section/trend_rank';

  /// 折扣排行
  static const String discountRank = '/section/discount_rank';

  /// 套装推荐
  static const String suit = '/section/suit';

  // 市场相关界面

  // 物品品类在售详情（单个产品单元）
  static const String levelDetails = '/market/spu/page';

  // 单个物品详情（物品分类下的某个具体物品）
  static const String secondaryDetails = '/market/sku/page';

  // 物品分类详情页面
  static const String typeDetailPage = "/market/type_detail";

  /// 我的消息
  static const String myMessages = '/my/messages';

  /// 我的钱包
  static const String myWallet = '/my/wallet';
  static const String promptPay = '/my/wallet/promptPay';
  static const String payResult = '/my/wallet/payResult';
  static const String addBankCard = '/my/wallet/addBankCard';
  static const String trueMoney = '/my/wallet/trueMoney';

  /// 我的关注页面
  static const String collectionPage = '/my/follow';

  /// 我的商家中心页面
  static const String merchantPage = '/my/merchant';

  /// 等待付款
  static const String myBuyPay = '/my/buy/pay';

  /// 购买记录
  static const String myBuyLog = '/my/buy/log';

  /// 求购tabs
  static const String myWantTabs = '/my/want/tabs';

  /// 等待求购收货
  static const String myWantReceive = '/my/want/receive';

  // 发起求购
  static const String orderBy = '/want/launch';

  // 求购详情
  static const String myWantDetail = '/want/detail';

  // 设置相关界面
  /// 我的设置
  static const String mySetting = '/setting';
  static const String identification = '/setting/identification';
  static const String steamSetting = '/setting/steam';
  static const String steamTradeURL = '/setting/steam/url';
  static const String steamAPIKey = '/setting/steam/api';
  static const String safe = '/setting/safe';
  static const String nick = '/setting/nick';
  static const String msgSetting = '/setting/msg';
  static const String passwordSetting = '/setting/password';

  /// 账号设置
  static const String accountSetting = '/setting/account';

  /// 语言设置
  static const String languageSetting = '/setting/language';

  /// 修改昵称
  static const String changeNickNamePage = '/setting/changeNickNamePage';
  static const String about = '/setting/about';
  static const String settingPushPage = '/setting/push';

  /// 绑定手机号
  static const String bindPhone = '/setting/bind_phone'; // 准备弃用
  static const String bindPhoneInputNumber = '/setting/bind_phone_input_number';
  static const String bindPhoneInputCode = '/setting/bind_phone_input_code';

  /// 帮助中心
  // static const String helpCenter = '/help';
  // static const String helpDetail = '/help/detail';
  /// 客服中心
  static const String customerServiceCenter = '/customer_service';
  // 充值记录
  static const String chargeLog = "/my/wallet/charge";
  static const String flowLog = "/my/wallet/flow";
  static const String withdrawLog = "/wallet/withdraw/log";

  // 搜索主页面（输入）
  static const String searchIndexPage = "/search/page";

  ///密码登录
  static const String loginByPassword = '/loginByPassword';

  /// 浏览器页面。url参数需要编码
  static const String browser = '/browser';

  /// 测试浏览器页面。url参数需要编码
  static const String browserTester = '/browser/test';

  // Demo页面
  static const String demoSearchEnter = "/demo/demoSearchEnter";

  // Demo页面
  static const String demoSearchKeyword = "/demo/demoSearchKeyword";

  // Demo页面
  static const String demoCustomTabBar = "/demo/demoCustomTabBar";

  // Demo页面
  static const String demoTabAppBarPage = "/demo/demoTabAppBarPage";

  // Demo页面
  static const String demoNetImagePage = "/demo/demoNetImagePage";

  // Demo页面
  static const String demoScreenRotate = "/demo/demoScreenRotate";

  // Demo页面
  static const String demoSliverAppBarPage = "/demo/demoSliverAppBarPage";

  // Demo页面
  static const String demoShowGifPage = "/demo/demoShowGifPage";

  // Demo页面
  static const String demoIntlPage = "/demo/demoIntlPage";

  // Demo页面
  static const String demoPlaceholderPage = "/demo/demoPlaceholderPage";

  /// 饰品小组件演示
  // static const String demoAccessoryWidgets = '/demo/accessoryWidgetsPage';
  /// 全屏弹窗组件
  static const String demoAppDialog = '/demo/appDialogPage';
}
