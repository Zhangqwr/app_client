// 路由页面名称
class RouteName {
  /// 跟路径
  static const String root = "/";

  /// app主页
  static const String appMain = '/main';

  /// 闪屏页
  static const String splashPage = '/splashPage';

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

  /// 更新steam cookie
  static const String revealSteamURL = "/steam/reveal_url";

  /// 自动处理steam报价
  static const String handleSteamTradeOffer = "/steam/handle_trade_offer";

  /// 注册后引导页1
  static const String guideOne = '/guide/transaction/first';

  /// 注册后引导页2
  static const String guideTwo = '/guide/transaction/second';

  /// 登录验证码
  static const String verifyCode = '/verify_code';

  /// 报价助手
  static const String transactionQuotationAssistant =
      '/tool/transactionQuotationAssistant';

  // 市场相关界面

  /// 我的消息
  static const String myMessages = '/my/messages';

  /// 我的关注页面
  static const String collectionPage = '/my/follow';

  /// 我的商家中心页面
  static const String merchantPage = '/my/merchant';

  /// 兑换码页面
  static const String exchangeCodePage = '/my/exchange';

  /// 等待付款
  static const String myBuyPay = '/my/buy/pay';

  /// 购买记录
  static const String myBuyLog = '/my/buy/log';

  // 设置相关界面
  static const String identification = '/setting/identification';
  static const String steamTradeURL = '/setting/steam/url';
  static const String steamAPIKey = '/setting/steam/api';
  static const String safe = '/setting/safe';
  static const String nick = '/setting/nick';
  static const String passwordSetting = '/setting/password';

  /// 绑定手机号
  static const String bindPhone = '/setting/bind_phone'; // 准备弃用

  /// 帮助中心
  // static const String helpCenter = '/help';
  // static const String helpDetail = '/help/detail';

  // 搜索主页面（输入）
  static const String searchIndexPage = "/search/page";
}
