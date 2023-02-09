// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'zh';

  static String m0(num) => "${num} 天前";

  static String m1(num) => "${num} 小时前";

  static String m2(num) => "${num} 分钟前";

  static String m3(num) => "${num} 年前";

  static String m4(name) => "相对于${name}";

  static String m5(time) => "您支付成功后，请5分钟内发送Steam报价，卖家将在${time}内发货";

  static String m6(minutes) => "在成立订单后 ${minutes} 分钟，可以执行取消订单操作，请耐心等待卖家发货。";

  static String m7(param1, param2) => "成功改价 ${param1} 件，失败 ${param2} 件";

  static String m8(param1) => "确认下架选中的饰品吗？（共 ${param1} 件）";

  static String m9(name) => "当前语言 ${name}";

  static String m10(num) => "${num}求购";

  static String m11(param1, param2) => "总求购${param1}件，已完成${param2}件，是否终止订单";

  static String m12(error) => "${error}";

  static String m13(name) => "更改为${name}";

  static String m14(userAgreement, privacyPolicy, cookiePolicy) =>
      "有关更多信息，请参阅我们的${userAgreement}&${privacyPolicy}及${cookiePolicy}";

  static String m15(length) => "请输入${length}位银行卡号";

  static String m16(object) => "请输入您的${object}";

  static String m17(name) => "该饰品已被 ${name} 购买";

  static String m18(num) => "总共成交${num}件饰品";

  static String m19(min, max) => "2.充值额度为 ${min}~${max}。";

  static String m20(min, max) => "2.每次充值额度为${min}-${max}美金";

  static String m21(count, amount) => "共 ${count} 件，预收益 ${amount}";

  static String m22(days) => "已提交，预计${days}日内到账";

  static String m23(param1, param2) => "成功下架 ${param1} 件，失败 ${param2} 件";

  static String m24(param1, param2) => "${param1} , s ${param2}";

  static String m25(param1, param2) => "成功上架 ${param1} 件，失败 ${param2} 件";

  static String m26(number) => "共${number}件饰品";

  static String m27(time) => "1.卖家发起供应报价后，您（求购方）需要在${time}内接受报价，";

  static String m28(code) => "磨损:${code}";

  static String m29(code) => "图案模板:${code}";

  static String m30(code) => "皮肤编号:${code}";

  static String m31(code) => "您朋友的邀请码：${code}";

  static String m32(number) => "您已累计获取 ${number} 次抽奖机会";

  static String m33(min, max, rate, min_fee) =>
      "1. 提现限额 ${min}~${max}，提现手续费 ${rate}% 最低  ${min_fee}，向上取整；";

  static String m34(count, day) => "2.单日最多提现  ${count} 次，提现后  ${day} 日内到账；";

  static String m35(count) => "您当前有（${count}）笔待收货报价等待处理，请尽快处理。";

  static String m36(count) => "您当前有（${count}）笔待发货报价等待处理，请尽快处理。";

  static String m37(time) => "买家购买后，需要您在${time}回应报价";

  static String m38(Account) =>
      "检测到您绑定的Steam账号【${Account}】暂不能交易。无法使用购买，上架，求购，供应功能";

  static String m39(code) => "您的邀请码：${code}";

  static String m40(url) => "您的邀请链接：${url}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "IKnow": MessageLookupByLibrary.simpleMessage("我知道了"),
        "Resend": MessageLookupByLibrary.simpleMessage("重发"),
        "abortAllTradeOfferProcessing":
            MessageLookupByLibrary.simpleMessage("终止报价"),
        "abortTradeOfferPleaseWait":
            MessageLookupByLibrary.simpleMessage("终止报价中，请等待..."),
        "aboutUs": MessageLookupByLibrary.simpleMessage("关于我们"),
        "abrasion": MessageLookupByLibrary.simpleMessage("磨损"),
        "accessoryWanting": MessageLookupByLibrary.simpleMessage("饰品正在求购"),
        "accessoryWantingPleaseTerminalIt":
            MessageLookupByLibrary.simpleMessage(
                "饰品最多存在一个求购订单，请先终止后再发起新的求购订单。"),
        "accountBalanceSymbol":
            MessageLookupByLibrary.simpleMessage("账号余额(泰铢)"),
        "accountExceptionContactCustomerService":
            MessageLookupByLibrary.simpleMessage("账号异常，请联系客服"),
        "accountForbidden": MessageLookupByLibrary.simpleMessage("账号封禁"),
        "accountFrozenSymbol": MessageLookupByLibrary.simpleMessage("冻结余额(泰铢)"),
        "accountMsg": MessageLookupByLibrary.simpleMessage("账号信息"),
        "accountViolationRemindMsg":
            MessageLookupByLibrary.simpleMessage("检测到您的账号已违规，已封禁供应功能，请稍后再试"),
        "add": MessageLookupByLibrary.simpleMessage("添加"),
        "agentSpecialArea": MessageLookupByLibrary.simpleMessage("探员专区"),
        "agoDays": m0,
        "agoHours": m1,
        "agoMinutes": m2,
        "agoYears": m3,
        "agreementTips": MessageLookupByLibrary.simpleMessage("登录或注册即表示您同意"),
        "aliPay": MessageLookupByLibrary.simpleMessage("支付宝支付"),
        "all": MessageLookupByLibrary.simpleMessage("全部"),
        "allGame": MessageLookupByLibrary.simpleMessage("全部游戏"),
        "allHadRead": MessageLookupByLibrary.simpleMessage("全部已读"),
        "allSelect": MessageLookupByLibrary.simpleMessage("全选"),
        "allSelling": MessageLookupByLibrary.simpleMessage("出售记录"),
        "allowCookie": MessageLookupByLibrary.simpleMessage("允许使用Cookie"),
        "and": MessageLookupByLibrary.simpleMessage("和"),
        "anniversary": MessageLookupByLibrary.simpleMessage("纪念"),
        "appDownload": MessageLookupByLibrary.simpleMessage("APP下载"),
        "appName": MessageLookupByLibrary.simpleMessage("应用名称"),
        "appearance": MessageLookupByLibrary.simpleMessage("外观"),
        "applePay": MessageLookupByLibrary.simpleMessage("苹果支付"),
        "artist": MessageLookupByLibrary.simpleMessage("艺术家"),
        "autoOpen": MessageLookupByLibrary.simpleMessage("自动弹出"),
        "autoProcessAllTradeOffer":
            MessageLookupByLibrary.simpleMessage("一键处理报价"),
        "autoReceiveDisabled": MessageLookupByLibrary.simpleMessage("已关闭自动收货"),
        "autoReceiveEnabled": MessageLookupByLibrary.simpleMessage("已开启自动收货"),
        "autoReceiveGoAppTips": MessageLookupByLibrary.simpleMessage(
            "请扫描二维码，下载CS2GO APP，在商城右上方「报价中心」点击「设置」，打开自动收货功能，更新steam cookie信息。"),
        "autoReceiveGoods": MessageLookupByLibrary.simpleMessage("自动收货"),
        "autoReceiveGoodsDescription":
            MessageLookupByLibrary.simpleMessage("自动收货说明"),
        "autoReceiveGoodsDialogTip":
            MessageLookupByLibrary.simpleMessage("开启自动收货后，卖家发起报价的订单系统自动收货"),
        "autoReceiveGoodsTips": MessageLookupByLibrary.simpleMessage(
            "开启后由卖家发起报价的订单无需手动接收报价，系统自动收货，steam登录失效后将自动关闭。"),
        "avatar": MessageLookupByLibrary.simpleMessage("头像"),
        "award": MessageLookupByLibrary.simpleMessage("奖励"),
        "backToPreviousStep": MessageLookupByLibrary.simpleMessage("返回上一步"),
        "balance": MessageLookupByLibrary.simpleMessage("余额"),
        "balanceDesc":
            MessageLookupByLibrary.simpleMessage("该余额是通过充值获得，只能用于饰品购买，不可提现"),
        "balanceFrozen": MessageLookupByLibrary.simpleMessage("冻结余额"),
        "balanceFrozenDesc": MessageLookupByLibrary.simpleMessage(
            "包含求购和购买进行中订单的余额，包含可提现和不可提现余额"),
        "balanceFrozenUsDesc":
            MessageLookupByLibrary.simpleMessage("包含购买进行中订单的余额"),
        "balanceNoWithdrawal": MessageLookupByLibrary.simpleMessage("不可提现余额"),
        "balanceNoWithdrawalDesc": MessageLookupByLibrary.simpleMessage(
            "该余额是通过充值获得，只能用于饰品购买，不可提现（进行余额支出时，优先使用此余额）"),
        "balanceNotEnough": MessageLookupByLibrary.simpleMessage("余额不足"),
        "balancePay": MessageLookupByLibrary.simpleMessage("余额支付"),
        "balanceWithdrawal": MessageLookupByLibrary.simpleMessage("可提现余额"),
        "balanceWithdrawalDesc":
            MessageLookupByLibrary.simpleMessage("该余额是通过售卖饰品道具获得，可提现"),
        "banCookie": MessageLookupByLibrary.simpleMessage("禁止使用Cookie"),
        "bankAgent": MessageLookupByLibrary.simpleMessage("银行机构"),
        "bankCard": MessageLookupByLibrary.simpleMessage("银行卡"),
        "bankCardNumber": MessageLookupByLibrary.simpleMessage("银行卡号"),
        "bankcardNumberError": MessageLookupByLibrary.simpleMessage("银行卡号格式错误"),
        "beRelativeToUsedForPriceRelations": m4,
        "bindPhoneDescribe":
            MessageLookupByLibrary.simpleMessage("为了及时通知您发货，请验证手机号"),
        "bindPhoneDescribeDetailed": MessageLookupByLibrary.simpleMessage(
            "您的手机号仅用于接受交易信息，CS2GO不会通过手机号向您索要Steam账号或者其他信息"),
        "bindPhoneInputCodeDescribe":
            MessageLookupByLibrary.simpleMessage("请您输入短信验证码"),
        "bindPhoneNumber": MessageLookupByLibrary.simpleMessage("绑定手机号"),
        "bindPhoneNumberError": MessageLookupByLibrary.simpleMessage("绑定手机号失败"),
        "bindPhoneNumberSuc": MessageLookupByLibrary.simpleMessage("绑定手机号成功"),
        "bindPhoneRemindMsg":
            MessageLookupByLibrary.simpleMessage("将用于通知您的账号和交易信息"),
        "bindSteam": MessageLookupByLibrary.simpleMessage("绑定Steam"),
        "bindSteamApiKey":
            MessageLookupByLibrary.simpleMessage("绑定Steam API KEY"),
        "bindSteamHadProblemRemind": MessageLookupByLibrary.simpleMessage(
            "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈"),
        "bindSteamTradeLink":
            MessageLookupByLibrary.simpleMessage("绑定Steam交易链接"),
        "bindingSucceeded": MessageLookupByLibrary.simpleMessage("绑定成功"),
        "buyDqfPaymentNotice": MessageLookupByLibrary.simpleMessage(
            "您支付成功后，卖家12小时内发货，您需要在12小时内收货"),
        "buyError": MessageLookupByLibrary.simpleMessage("购买失败"),
        "buyFlow": MessageLookupByLibrary.simpleMessage("如何购买CSGO饰品"),
        "buyForbidden": MessageLookupByLibrary.simpleMessage("购买禁封"),
        "buyOrder": MessageLookupByLibrary.simpleMessage("购买订单"),
        "buyOrderWaitPay": MessageLookupByLibrary.simpleMessage("购买待付款"),
        "buyOrderWaitPayDesc":
            MessageLookupByLibrary.simpleMessage("您当前有购买待付款的物品，请前往付款"),
        "buyPaymentNotice": m5,
        "buyPrice": MessageLookupByLibrary.simpleMessage("购买价格"),
        "buySuc": MessageLookupByLibrary.simpleMessage("购买成功"),
        "buyTips": MessageLookupByLibrary.simpleMessage("购买需知"),
        "buyTips1":
            MessageLookupByLibrary.simpleMessage("1.您发起报价后，卖家将在12小时内回应报价。"),
        "buyTips2": MessageLookupByLibrary.simpleMessage(
            "2.卖家恶意取消、修改、超时将受到系统惩罚，并原路退款。"),
        "buyTips3": MessageLookupByLibrary.simpleMessage(
            "3.如需取消报价，请在付款30分钟后取消报价，否则将受到系统惩罚。"),
        "buyTips4": MessageLookupByLibrary.simpleMessage(
            "*卖家回应报价后，您无需再确认收货，请不要接受卖家修改后的Steam交易报价"),
        "buyTips5":
            MessageLookupByLibrary.simpleMessage("1.购买成功后，卖家将在12小时内发起报价。"),
        "buyTips6":
            MessageLookupByLibrary.simpleMessage("2.买家恶意取消，超时和修改报价，将受到系统惩罚。"),
        "buyTips7": MessageLookupByLibrary.simpleMessage(
            "*卖家发起报价后，您需要在12小时内确认收货，请留意消息通知。"),
        "buyer": MessageLookupByLibrary.simpleMessage("买家"),
        "buyerAccountError": MessageLookupByLibrary.simpleMessage("买家账号异常"),
        "buyerCancelOrder": MessageLookupByLibrary.simpleMessage("买家取消订单"),
        "buyerCancelTrade": MessageLookupByLibrary.simpleMessage("买家取消报价"),
        "buyerConfirm": MessageLookupByLibrary.simpleMessage("买家确认"),
        "buyerJoinSteam": MessageLookupByLibrary.simpleMessage("买家加入Steam："),
        "buyerReceiveTimeout": MessageLookupByLibrary.simpleMessage("买家收货超时"),
        "buyerSendOfferFailed":
            MessageLookupByLibrary.simpleMessage("买家发送报价失败"),
        "buyerSendOfferTimeout": MessageLookupByLibrary.simpleMessage("买家报价超时"),
        "canLoadingText": MessageLookupByLibrary.simpleMessage("松手开始加载数据"),
        "canRefreshText": MessageLookupByLibrary.simpleMessage("松开开始刷新数据"),
        "canSeeInBuyList": MessageLookupByLibrary.simpleMessage("可前往购买订单查看。"),
        "canSeeInSellList": MessageLookupByLibrary.simpleMessage("可前往出售订单查看。"),
        "canTwoLevelText": MessageLookupByLibrary.simpleMessage("释放手势,进入二楼"),
        "cancel": MessageLookupByLibrary.simpleMessage("取消"),
        "cancelDQFOrderConfirmTips": MessageLookupByLibrary.simpleMessage(
            "确认后我们将申请取消该订单，如果取消成功，则更改订单状态并退款。"),
        "cancelOrder": MessageLookupByLibrary.simpleMessage("取消订单"),
        "cancelOrderConfirmTips": MessageLookupByLibrary.simpleMessage(
            "确认后需要您手动取消交易报价，如果取消成功，则更改订单状态并退款。"),
        "cancelOrderDidSummitTips": MessageLookupByLibrary.simpleMessage(
            "我们将帮您申请取消订单，若成功取消则会 关闭该订单并退款至余额，请您耐心等待"),
        "cancelOrderTips": m6,
        "cancelPay": MessageLookupByLibrary.simpleMessage("取消支付"),
        "cancelled": MessageLookupByLibrary.simpleMessage("已取消"),
        "cancelling": MessageLookupByLibrary.simpleMessage("已申请取消"),
        "cancellingByBuyer": MessageLookupByLibrary.simpleMessage("买家已申请取消"),
        "cancellingBySeller": MessageLookupByLibrary.simpleMessage("卖家已申请取消"),
        "cannotSellWhenShopOffline": MessageLookupByLibrary.simpleMessage(
            "店铺已离线，无法上架新物品，请开启店铺状态后，再次上架。"),
        "carefullyOrnaments": MessageLookupByLibrary.simpleMessage("精选饰品"),
        "carefullyOrnamentsTitle": MessageLookupByLibrary.simpleMessage("饰品筛选"),
        "cashBalanceOutRange":
            MessageLookupByLibrary.simpleMessage("可提现余额不在范围内"),
        "changNewPhone": MessageLookupByLibrary.simpleMessage("请输入新的手机号"),
        "changePhone": MessageLookupByLibrary.simpleMessage("更换手机号"),
        "changePriceResultNumberNotice": m7,
        "changeThePrice": MessageLookupByLibrary.simpleMessage("更改价格"),
        "changeVerify":
            MessageLookupByLibrary.simpleMessage("为了您的账号安全，换绑前请先验证身份"),
        "changesAmount": MessageLookupByLibrary.simpleMessage("变动金额"),
        "check": MessageLookupByLibrary.simpleMessage("检查"),
        "checkBuyerMsgAndWaitBuyerReceive":
            MessageLookupByLibrary.simpleMessage("注意核对买家Steam信息，确认后，请等待买家接受报价"),
        "checkNothing": MessageLookupByLibrary.simpleMessage("未查询到结果"),
        "clickToAudition": MessageLookupByLibrary.simpleMessage("点击试听"),
        "clickToBuy": MessageLookupByLibrary.simpleMessage("点击购买"),
        "clickToView": MessageLookupByLibrary.simpleMessage("点击查看"),
        "clickToViewDetails": MessageLookupByLibrary.simpleMessage("点击查看详情"),
        "close": MessageLookupByLibrary.simpleMessage("关闭"),
        "clothChapter": MessageLookupByLibrary.simpleMessage("布章"),
        "codeMessage": MessageLookupByLibrary.simpleMessage("已发送验证码至手机"),
        "codeVerification": MessageLookupByLibrary.simpleMessage("验证码"),
        "codeVerificationHadSend":
            MessageLookupByLibrary.simpleMessage("验证码已发送"),
        "codeVerificationSendError":
            MessageLookupByLibrary.simpleMessage("验证码发送失败"),
        "comeinStock": MessageLookupByLibrary.simpleMessage("饰品入库"),
        "commonBtnTitleBack": MessageLookupByLibrary.simpleMessage("返回"),
        "commonBtnTitleBuy": MessageLookupByLibrary.simpleMessage("购买"),
        "commonBtnTitleCancel": MessageLookupByLibrary.simpleMessage("取消"),
        "commonBtnTitleChangePrice": MessageLookupByLibrary.simpleMessage("改价"),
        "commonBtnTitleConfirm": MessageLookupByLibrary.simpleMessage("确定"),
        "commonBtnTitleDealHistory":
            MessageLookupByLibrary.simpleMessage("成交历史"),
        "commonBtnTitleHistoricalTrend":
            MessageLookupByLibrary.simpleMessage("历史走势"),
        "commonBtnTitleReset": MessageLookupByLibrary.simpleMessage("重置"),
        "commonBtnTitleSell": MessageLookupByLibrary.simpleMessage("出售"),
        "commonBtnTitleSupply": MessageLookupByLibrary.simpleMessage("供应"),
        "commonBtnTitleSure": MessageLookupByLibrary.simpleMessage("确认"),
        "commonBtnTitleTermination": MessageLookupByLibrary.simpleMessage("终止"),
        "commonBtnTitleToMarket": MessageLookupByLibrary.simpleMessage("前往市场"),
        "commonBtnTitleToMarketShort":
            MessageLookupByLibrary.simpleMessage("前往市场"),
        "commonBtnTitleWant": MessageLookupByLibrary.simpleMessage("求购"),
        "compareShort": MessageLookupByLibrary.simpleMessage("较"),
        "comparison": MessageLookupByLibrary.simpleMessage("对比"),
        "complete": MessageLookupByLibrary.simpleMessage("完成"),
        "completeSetup": MessageLookupByLibrary.simpleMessage("完成设置"),
        "confirmBinding": MessageLookupByLibrary.simpleMessage("确认绑定"),
        "confirmCancel": MessageLookupByLibrary.simpleMessage("确认取消"),
        "confirmChangePrice": MessageLookupByLibrary.simpleMessage("确认改价"),
        "confirmDownTheShelvesSelectedGoods": m8,
        "confirmOffer": MessageLookupByLibrary.simpleMessage("确认报价"),
        "confirmPay": MessageLookupByLibrary.simpleMessage("确认支付"),
        "confirmPhoneNumber": MessageLookupByLibrary.simpleMessage("确认手机号"),
        "confirmProvide": MessageLookupByLibrary.simpleMessage("确认供应"),
        "confirmSell": MessageLookupByLibrary.simpleMessage("确认上架"),
        "confirmSteamJoinTimeTip":
            MessageLookupByLibrary.simpleMessage("请逐个核对买家日期，谨防诈骗"),
        "confirmTermination": MessageLookupByLibrary.simpleMessage("确认终止"),
        "confirmToWithdraw": MessageLookupByLibrary.simpleMessage("确认提现"),
        "confirmToken": MessageLookupByLibrary.simpleMessage("立即确认令牌"),
        "confirmVerificationCode":
            MessageLookupByLibrary.simpleMessage("确认验证码"),
        "confirmWant": MessageLookupByLibrary.simpleMessage("确认求购"),
        "connectServerTimeout": MessageLookupByLibrary.simpleMessage("链接服务器超时"),
        "contactCustomerService": MessageLookupByLibrary.simpleMessage("联系客服"),
        "continueInApp": MessageLookupByLibrary.simpleMessage("请在APP完成后续操作"),
        "continueLearning": MessageLookupByLibrary.simpleMessage("继续学习"),
        "continueOnSell": MessageLookupByLibrary.simpleMessage("继续上架"),
        "continuePay": MessageLookupByLibrary.simpleMessage("继续支付"),
        "continuePaymentTip":
            MessageLookupByLibrary.simpleMessage("在个人中心「买家中心」-「购买订单」可继续支付"),
        "contractDamage": MessageLookupByLibrary.simpleMessage("违约金"),
        "cookieClause": MessageLookupByLibrary.simpleMessage("Cookie条款"),
        "cookieFeature":
            MessageLookupByLibrary.simpleMessage("但是您可能无法使用网站的所有功能。"),
        "cookiePolicy": MessageLookupByLibrary.simpleMessage("Cookie 政策"),
        "cookiePolicys": MessageLookupByLibrary.simpleMessage("Cookie政策"),
        "cookiePrivacyPolicy": MessageLookupByLibrary.simpleMessage("隐私政策"),
        "cookieTitle": MessageLookupByLibrary.simpleMessage(
            "我们使用 Cookie 和技术工具来分析本网站的流量，增强您的体验，如果您禁止Cookie，不会影响网站的正常运行，"),
        "cookieUserAgreement": MessageLookupByLibrary.simpleMessage("用户协议"),
        "copy": MessageLookupByLibrary.simpleMessage("复制"),
        "copyFail": MessageLookupByLibrary.simpleMessage("复制失败"),
        "copySuc": MessageLookupByLibrary.simpleMessage("复制成功"),
        "copyright": MessageLookupByLibrary.simpleMessage(
            "由 Steam 提供技术支持，不附属于 Valve 公司。"),
        "createWantResultToast": MessageLookupByLibrary.simpleMessage("创建求购成功"),
        "csgoInventoryFullPleaseCleanFirst":
            MessageLookupByLibrary.simpleMessage(
                "Steam csgo库存已达上限，请先清理库存后再进行购买。（清理后请前往饰品上架页面刷新库存）"),
        "currencySymbol": MessageLookupByLibrary.simpleMessage("￥"),
        "currentHighest": MessageLookupByLibrary.simpleMessage("当前最高"),
        "currentLanguage": m9,
        "currentSelling": MessageLookupByLibrary.simpleMessage("当前在售"),
        "currentSellingNum": MessageLookupByLibrary.simpleMessage("件在售"),
        "currentVersionNumber": MessageLookupByLibrary.simpleMessage("当前版本"),
        "currentWanting": MessageLookupByLibrary.simpleMessage("当前求购"),
        "currentWantingNum": m10,
        "custom": MessageLookupByLibrary.simpleMessage("自定义"),
        "customExterior": MessageLookupByLibrary.simpleMessage("自定义磨损"),
        "customFadePhase": MessageLookupByLibrary.simpleMessage("自定义渐变区间"),
        "customerServiceCenter": MessageLookupByLibrary.simpleMessage("客服中心"),
        "dataNotFound": MessageLookupByLibrary.simpleMessage("数据不存在"),
        "day": MessageLookupByLibrary.simpleMessage("天"),
        "deSelling": MessageLookupByLibrary.simpleMessage("已下架"),
        "deSellingFail": MessageLookupByLibrary.simpleMessage("下架失败"),
        "decreaseRange": MessageLookupByLibrary.simpleMessage("降幅"),
        "degreeWear": MessageLookupByLibrary.simpleMessage("磨损度"),
        "discountLoans": MessageLookupByLibrary.simpleMessage("折扣"),
        "discountRank": MessageLookupByLibrary.simpleMessage("折扣榜单"),
        "doYouPaied": MessageLookupByLibrary.simpleMessage("您是否支付完成"),
        "downTheShelves": MessageLookupByLibrary.simpleMessage("下架"),
        "downTheShelvesConfirm": MessageLookupByLibrary.simpleMessage("下架确认"),
        "downloadApp": MessageLookupByLibrary.simpleMessage("下载APP"),
        "downloadNow": MessageLookupByLibrary.simpleMessage("立即下载"),
        "dqfBuySuccessMessage": MessageLookupByLibrary.simpleMessage(
            "卖家将在 12 小时内发起报价，您需要在卖家发起报价后 12 小时内确认收货，请留意消息通知。"),
        "endDistance": MessageLookupByLibrary.simpleMessage("距结束"),
        "endWantingToolTips": m11,
        "error": m12,
        "errorTipsVerificationCodePleaseInputAgain":
            MessageLookupByLibrary.simpleMessage("验证码错误，请重新输入"),
        "estimatePrice": MessageLookupByLibrary.simpleMessage("估值"),
        "estimatedUnfreezingBalance":
            MessageLookupByLibrary.simpleMessage("预计解冻余额："),
        "estimatedWithdraw": MessageLookupByLibrary.simpleMessage("预计到账"),
        "exchangeCode": MessageLookupByLibrary.simpleMessage("输入兑换码"),
        "exchangeSubmit": MessageLookupByLibrary.simpleMessage("确认兑换"),
        "expired": MessageLookupByLibrary.simpleMessage("已超时"),
        "expiresTime": MessageLookupByLibrary.simpleMessage("过期时间"),
        "fail": MessageLookupByLibrary.simpleMessage("失败"),
        "failedPleaseTryOrNot":
            MessageLookupByLibrary.simpleMessage("操作失败，是否再次尝试"),
        "failedToGetPleaseTryAgain":
            MessageLookupByLibrary.simpleMessage("获取失败，请重试"),
        "failureExchange": MessageLookupByLibrary.simpleMessage("取出失败"),
        "fasterSellPrice": MessageLookupByLibrary.simpleMessage("较快出售价格"),
        "fastestSellPrice": MessageLookupByLibrary.simpleMessage("极速出售价格"),
        "fillInfo": MessageLookupByLibrary.simpleMessage("立即完善"),
        "filterSortAbrasionAscending":
            MessageLookupByLibrary.simpleMessage("磨损升序"),
        "filterSortAbrasionDescending":
            MessageLookupByLibrary.simpleMessage("磨损降序"),
        "filterSortDefault": MessageLookupByLibrary.simpleMessage("默认排序"),
        "filterSortLastedRelease": MessageLookupByLibrary.simpleMessage("最新上架"),
        "filterSortPriceAscending":
            MessageLookupByLibrary.simpleMessage("价格升序"),
        "filterSortPriceDescending":
            MessageLookupByLibrary.simpleMessage("价格降序"),
        "fixAPrice": MessageLookupByLibrary.simpleMessage("定价"),
        "flowDetails": MessageLookupByLibrary.simpleMessage("流水明细"),
        "follow": MessageLookupByLibrary.simpleMessage("关注"),
        "fromSteamRelease": MessageLookupByLibrary.simpleMessage("从Steam上架"),
        "functionUnderDevelopment":
            MessageLookupByLibrary.simpleMessage("功能开发中"),
        "getApiKeyFail": MessageLookupByLibrary.simpleMessage("获取 API KEY 失败"),
        "getApiKeyReasonTips": MessageLookupByLibrary.simpleMessage(
            "需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。"),
        "getApiKeySuccess":
            MessageLookupByLibrary.simpleMessage("获取 API KEY 成功"),
        "getCodeVerification": MessageLookupByLibrary.simpleMessage("获取验证码"),
        "getSteamInfoRemindFirst": MessageLookupByLibrary.simpleMessage(
            "1.如果您未创建过 API KEY，点击获取前往设置（需开通Steam市场功能 充值5美元）"),
        "getSteamInfoRemindHighlight":
            MessageLookupByLibrary.simpleMessage("也请您注意请勿乱点击外站链接，防止API KEY被劫持"),
        "getSteamInfoRemindSecond":
            MessageLookupByLibrary.simpleMessage("2.Steam账号需绑定令牌，并超过7天"),
        "getTradeOfferLinkFail":
            MessageLookupByLibrary.simpleMessage("获取交易链接失败"),
        "getTradeOfferLinkSuccess":
            MessageLookupByLibrary.simpleMessage("获取交易链接成功"),
        "giveUp": MessageLookupByLibrary.simpleMessage("放弃"),
        "gladToServe": MessageLookupByLibrary.simpleMessage("很高兴为您服务"),
        "goApp": MessageLookupByLibrary.simpleMessage("前往App"),
        "goAppContinuePay": MessageLookupByLibrary.simpleMessage("请前往App继续支付"),
        "goAppVerifySteamCookie": MessageLookupByLibrary.simpleMessage(
            "需要验证您绑定的Steam账号，请前往App登录以完成验证"),
        "goLogin": MessageLookupByLibrary.simpleMessage("前往登录"),
        "goMeeting": MessageLookupByLibrary.simpleMessage("前往会场"),
        "goRecharge": MessageLookupByLibrary.simpleMessage("前往充值"),
        "goSteam": MessageLookupByLibrary.simpleMessage("查看Steam市场"),
        "goToGet": MessageLookupByLibrary.simpleMessage("前往获取"),
        "goToInventory": MessageLookupByLibrary.simpleMessage("前往库存"),
        "goToLineFeedBack":
            MessageLookupByLibrary.simpleMessage("点击前往 line 与客服反馈"),
        "goToLook": MessageLookupByLibrary.simpleMessage("前往查看"),
        "goToPublic": MessageLookupByLibrary.simpleMessage("前往公开"),
        "goToSet": MessageLookupByLibrary.simpleMessage("前往设置"),
        "goodsCDing": MessageLookupByLibrary.simpleMessage("该物品冷却中"),
        "goodsChangePrice": MessageLookupByLibrary.simpleMessage("饰品改价"),
        "goodsDetail": MessageLookupByLibrary.simpleMessage("饰品详情"),
        "goodsHadSellDetailTips":
            MessageLookupByLibrary.simpleMessage("当前商品已被其他人买走啦，下次记得动作要快啊~"),
        "goodsMsg": MessageLookupByLibrary.simpleMessage("饰品信息"),
        "goodsSelling": MessageLookupByLibrary.simpleMessage("该物品上架中"),
        "goodsToTheShelves": MessageLookupByLibrary.simpleMessage("饰品上架"),
        "goodsUnableToTrade": MessageLookupByLibrary.simpleMessage("此物品已无法交易"),
        "goodsUnavailable": MessageLookupByLibrary.simpleMessage("该物品不可交易"),
        "guideAnalyzing3DTips":
            MessageLookupByLibrary.simpleMessage("点击这里开始解析3D"),
        "guideOpenNoticeByReject":
            MessageLookupByLibrary.simpleMessage("为了更及时的通知您交易消息 请前往系统设置中允许通知"),
        "guideViewDetailsAnalyzing2DTips":
            MessageLookupByLibrary.simpleMessage("点击图片查看2D解析"),
        "guideViewDetailsAnalyzing3DTips":
            MessageLookupByLibrary.simpleMessage("点击这里查看3D解析"),
        "hadFollow": MessageLookupByLibrary.simpleMessage("已关注"),
        "hadInvalid": MessageLookupByLibrary.simpleMessage("已失效"),
        "hadWantingNoNewWanting": MessageLookupByLibrary.simpleMessage(
            "当前饰品求购有订单在进行中，无法终止。请在订单完成后再终止求购。"),
        "handleNow": MessageLookupByLibrary.simpleMessage("立即处理"),
        "haveExpired": MessageLookupByLibrary.simpleMessage("已过期"),
        "havingDownload": MessageLookupByLibrary.simpleMessage("我已下载"),
        "help": MessageLookupByLibrary.simpleMessage("帮助"),
        "hintTextInputClassName":
            MessageLookupByLibrary.simpleMessage("请输入品类名称"),
        "hintTextInputItemName":
            MessageLookupByLibrary.simpleMessage("请输入单品名称"),
        "hintTextInputMaxPrice": MessageLookupByLibrary.simpleMessage("最高价"),
        "hintTextInputMinPrice": MessageLookupByLibrary.simpleMessage("最低价"),
        "hintTextInputPrice": MessageLookupByLibrary.simpleMessage("请输入价格"),
        "hintTextInputTemplateNumber":
            MessageLookupByLibrary.simpleMessage("请输入模板编号0-1000"),
        "hintsSearchAccessory": MessageLookupByLibrary.simpleMessage("请输入饰品名称"),
        "hotProduct": MessageLookupByLibrary.simpleMessage("热门"),
        "hotRecommend": MessageLookupByLibrary.simpleMessage("热门推荐"),
        "hotRecommendTitle": MessageLookupByLibrary.simpleMessage("发现好饰品"),
        "hotSales": MessageLookupByLibrary.simpleMessage("热销"),
        "hour": MessageLookupByLibrary.simpleMessage("时"),
        "iSee": MessageLookupByLibrary.simpleMessage("我明白了"),
        "idleLoadingText": MessageLookupByLibrary.simpleMessage("上拉加载"),
        "idleRefreshText": MessageLookupByLibrary.simpleMessage("下拉刷新"),
        "ignore": MessageLookupByLibrary.simpleMessage("忽略"),
        "imageLoadingFailed": MessageLookupByLibrary.simpleMessage("图片加载失败..."),
        "immediatelyReceive": MessageLookupByLibrary.simpleMessage("立即收货"),
        "immediatelySendOffer": MessageLookupByLibrary.simpleMessage("立即发送报价"),
        "include": MessageLookupByLibrary.simpleMessage("包括"),
        "includeNonWithdrawalBalance":
            MessageLookupByLibrary.simpleMessage("包含不可提现余额"),
        "increaseRange": MessageLookupByLibrary.simpleMessage("涨幅"),
        "inputCodeVerification": MessageLookupByLibrary.simpleMessage("输入验证码"),
        "inputPhoneNumber": MessageLookupByLibrary.simpleMessage("输入您手机号"),
        "introduce": MessageLookupByLibrary.simpleMessage("介绍"),
        "invalidGoods": MessageLookupByLibrary.simpleMessage("无效饰品"),
        "invalidWant": MessageLookupByLibrary.simpleMessage("无效求购"),
        "inventoryClose": MessageLookupByLibrary.simpleMessage("库存未公开"),
        "inventoryDisclosureSteam":
            MessageLookupByLibrary.simpleMessage("Steam 库存公开"),
        "inventoryFull": MessageLookupByLibrary.simpleMessage("库存上限"),
        "inventoryInvisible": MessageLookupByLibrary.simpleMessage("库存未公开"),
        "inventoryNotDisclosedManualSetting":
            MessageLookupByLibrary.simpleMessage("库存未公开，请手动设置"),
        "inventoryOpen": MessageLookupByLibrary.simpleMessage("库存已公开"),
        "inviteCode": MessageLookupByLibrary.simpleMessage("邀请码"),
        "iwantMoreThink": MessageLookupByLibrary.simpleMessage("我再想想"),
        "joinedSteam": MessageLookupByLibrary.simpleMessage("加入Steam"),
        "lackBuyerAndSellerTime":
            MessageLookupByLibrary.simpleMessage("缺少买卖方时间"),
        "languageChangeDesc": m13,
        "languageChangeTitle": MessageLookupByLibrary.simpleMessage("更改语言"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("英语"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("泰语"),
        "leftTimeToPay": MessageLookupByLibrary.simpleMessage("支付剩余时间"),
        "loadErrorClickRetry":
            MessageLookupByLibrary.simpleMessage("加载出错，点击重试"),
        "loadErrorTryAgainLater":
            MessageLookupByLibrary.simpleMessage("请求失败，请稍后重试"),
        "loadFailedText": MessageLookupByLibrary.simpleMessage("加载失败"),
        "loadingText": MessageLookupByLibrary.simpleMessage("加载中…"),
        "loadingWaitMoment": MessageLookupByLibrary.simpleMessage("加载中，请稍后"),
        "logOut": MessageLookupByLibrary.simpleMessage("退出登录"),
        "logOutError": MessageLookupByLibrary.simpleMessage("退出失败"),
        "loginAtOnce": MessageLookupByLibrary.simpleMessage("立即登录"),
        "loginBySteam": MessageLookupByLibrary.simpleMessage("通过Steam登录"),
        "loginFailureReminder":
            MessageLookupByLibrary.simpleMessage("登录失效，请重新登录"),
        "loginIntroduce": MessageLookupByLibrary.simpleMessage("用CS2GO更新您的饰品"),
        "loginLookMoreRemind":
            MessageLookupByLibrary.simpleMessage("登录CS2GO，可查看更多"),
        "loginOrRegister": MessageLookupByLibrary.simpleMessage("登录 / 注册"),
        "look3d": MessageLookupByLibrary.simpleMessage("3D查看"),
        "look3dInfo": MessageLookupByLibrary.simpleMessage("直接在浏览器中查看饰品的3D模型"),
        "lookAll": MessageLookupByLibrary.simpleMessage("查看全部"),
        "lookHelps": MessageLookupByLibrary.simpleMessage("查看帮助"),
        "lookMore": MessageLookupByLibrary.simpleMessage("查看更多"),
        "lookOrder": MessageLookupByLibrary.simpleMessage("查看订单"),
        "lookWant": MessageLookupByLibrary.simpleMessage("查看求购"),
        "lowPrice": MessageLookupByLibrary.simpleMessage("最低的价格"),
        "lowPriceInfo":
            MessageLookupByLibrary.simpleMessage("CS2GO提供全网最低的饰品价格"),
        "lowestPrice": MessageLookupByLibrary.simpleMessage("超低价定价"),
        "makeSteamInventoryVisible":
            MessageLookupByLibrary.simpleMessage("公开 Steam 库存"),
        "marketItemNotExist": MessageLookupByLibrary.simpleMessage("饰品已售出"),
        "mattersNeedAttention": MessageLookupByLibrary.simpleMessage("注意事项"),
        "maxPrice": MessageLookupByLibrary.simpleMessage("最高价格"),
        "maxPriceDifference": MessageLookupByLibrary.simpleMessage("价差榜"),
        "maxWantPrice": MessageLookupByLibrary.simpleMessage("求购最高"),
        "maxWithdraw": MessageLookupByLibrary.simpleMessage("最多可提现"),
        "maximumDiscount": MessageLookupByLibrary.simpleMessage("优惠最大"),
        "merge": MessageLookupByLibrary.simpleMessage("合并"),
        "message": MessageLookupByLibrary.simpleMessage("消息"),
        "minPrice": MessageLookupByLibrary.simpleMessage("最低价格"),
        "minSellPrice": MessageLookupByLibrary.simpleMessage("最低售价"),
        "mineMenuItemTitleBuyOrder":
            MessageLookupByLibrary.simpleMessage("购买订单"),
        "mineMenuItemTitleCollectClass":
            MessageLookupByLibrary.simpleMessage("收藏品类"),
        "mineMenuItemTitleCollectItem":
            MessageLookupByLibrary.simpleMessage("关注单品"),
        "mineMenuItemTitleHelpCenter":
            MessageLookupByLibrary.simpleMessage("帮助中心"),
        "mineMenuItemTitleMerchantSet":
            MessageLookupByLibrary.simpleMessage("商家中心"),
        "mineMenuItemTitleMyCollect":
            MessageLookupByLibrary.simpleMessage("收藏"),
        "mineMenuItemTitleMyWant": MessageLookupByLibrary.simpleMessage("我的求购"),
        "mineMenuItemTitleSellingManage":
            MessageLookupByLibrary.simpleMessage("在售管理"),
        "mineMenuItemTitleSellingOrder":
            MessageLookupByLibrary.simpleMessage("出售订单"),
        "mineMenuItemTitleShopSet":
            MessageLookupByLibrary.simpleMessage("店铺设置"),
        "mineMenuItemTitleSteamSet":
            MessageLookupByLibrary.simpleMessage("Steam设置"),
        "mineMenuItemTitleWaitReceive":
            MessageLookupByLibrary.simpleMessage("待收货"),
        "mineMenuItemTitleWaitSend":
            MessageLookupByLibrary.simpleMessage("待发货"),
        "mineMenuItemTitleWallet": MessageLookupByLibrary.simpleMessage("我的钱包"),
        "mineMenuSectionTitleMyBuy":
            MessageLookupByLibrary.simpleMessage("我的购买"),
        "mineMenuSectionTitleMySell":
            MessageLookupByLibrary.simpleMessage("我的出售"),
        "modify": MessageLookupByLibrary.simpleMessage("修改"),
        "modifyPriceConfirm": MessageLookupByLibrary.simpleMessage("改价确认"),
        "modifyPriceFail": MessageLookupByLibrary.simpleMessage("改价失败"),
        "monetaryUnit": MessageLookupByLibrary.simpleMessage("铢"),
        "more": MessageLookupByLibrary.simpleMessage("更多"),
        "moreInformation": m14,
        "musicBoxSpecialArea": MessageLookupByLibrary.simpleMessage("音乐盒专区"),
        "musicBoxSpecialAreaIntro": MessageLookupByLibrary.simpleMessage(
            "音乐盒将替换游戏中的所有音乐，并且能和与您一起游戏的所有玩家分析。音乐盒分为普通音乐盒和数聚™音乐盒，俩者样式一样。区别为数限™的音乐盒具有数聚™技术，在其所有者装备时能跟踪若干统计数据。该物品记录官方竞技 MVP 次数。"),
        "musicKitAudition": MessageLookupByLibrary.simpleMessage("音乐盒试听"),
        "myFavorite": MessageLookupByLibrary.simpleMessage("我的收藏"),
        "myInventory": MessageLookupByLibrary.simpleMessage("我的库存"),
        "nameTags": MessageLookupByLibrary.simpleMessage("名称标签"),
        "needBuyOrderHandle":
            MessageLookupByLibrary.simpleMessage("您购买的物品，需要处理报价"),
        "needGuardConfirmDesc":
            MessageLookupByLibrary.simpleMessage("您有交易等待令牌确认"),
        "needSellOrderHandle":
            MessageLookupByLibrary.simpleMessage("您出售的物品，需要处理报价"),
        "needVerify": MessageLookupByLibrary.simpleMessage("Steam登录失效"),
        "needVerifyYourSteamAccount":
            MessageLookupByLibrary.simpleMessage("您的Steam登录已失效，请重新登录"),
        "networkError": MessageLookupByLibrary.simpleMessage("网络错误"),
        "newEditionUpdateText": MessageLookupByLibrary.simpleMessage("新版更新"),
        "newVersion": MessageLookupByLibrary.simpleMessage("有新版"),
        "nextStep": MessageLookupByLibrary.simpleMessage("下一步"),
        "nickName": MessageLookupByLibrary.simpleMessage("昵称"),
        "noCollectClass": MessageLookupByLibrary.simpleMessage("暂无收藏"),
        "noCollectItem": MessageLookupByLibrary.simpleMessage("暂无关注饰品"),
        "noData": MessageLookupByLibrary.simpleMessage("没有数据"),
        "noFeeInPromotionPeriod":
            MessageLookupByLibrary.simpleMessage("（活动期间，暂免手续费）"),
        "noLimitHero": MessageLookupByLibrary.simpleMessage("不限英雄"),
        "noMoreText": MessageLookupByLibrary.simpleMessage("没有更多数据了"),
        "noNext": MessageLookupByLibrary.simpleMessage("不再提示"),
        "noneTransaction": MessageLookupByLibrary.simpleMessage("不可交易"),
        "normalSellPrice": MessageLookupByLibrary.simpleMessage("正常出售价格"),
        "normalTransaction": MessageLookupByLibrary.simpleMessage("正常交易"),
        "noticeSystem": MessageLookupByLibrary.simpleMessage("系统通知"),
        "noticeTransaction": MessageLookupByLibrary.simpleMessage("交易通知"),
        "notification": MessageLookupByLibrary.simpleMessage("通知"),
        "number": MessageLookupByLibrary.simpleMessage("数量"),
        "obtain": MessageLookupByLibrary.simpleMessage("获取"),
        "offLine": MessageLookupByLibrary.simpleMessage("离线"),
        "officialCustomerService": MessageLookupByLibrary.simpleMessage("官方客服"),
        "oldVersion": MessageLookupByLibrary.simpleMessage("无新版"),
        "onLine": MessageLookupByLibrary.simpleMessage("在线"),
        "onSellFail": MessageLookupByLibrary.simpleMessage("上架失败"),
        "onSelling": MessageLookupByLibrary.simpleMessage("已上架"),
        "oneKeyFixPrice": MessageLookupByLibrary.simpleMessage("一键定价"),
        "oneKeySet": MessageLookupByLibrary.simpleMessage("一键设置"),
        "onlineCustomerService": MessageLookupByLibrary.simpleMessage("在线客服"),
        "open": MessageLookupByLibrary.simpleMessage("打开"),
        "openDate": MessageLookupByLibrary.simpleMessage("解封日期"),
        "openInventoryVisibleFail":
            MessageLookupByLibrary.simpleMessage("设置库存公开失败"),
        "openInventoryVisibleSuccess":
            MessageLookupByLibrary.simpleMessage("设置库存公开成功"),
        "openShopAfterUpdate":
            MessageLookupByLibrary.simpleMessage("更新后再开启店铺。"),
        "openShopNeeds": MessageLookupByLibrary.simpleMessage("开启店铺需要"),
        "operation": MessageLookupByLibrary.simpleMessage("操作"),
        "operationFailPleaseRecharge":
            MessageLookupByLibrary.simpleMessage("操作失败，账号余额不足，请前往充值。"),
        "orderBuyLog": MessageLookupByLibrary.simpleMessage("购买记录"),
        "orderDetail": MessageLookupByLibrary.simpleMessage("订单详情"),
        "orderExpiredOrFinished":
            MessageLookupByLibrary.simpleMessage("以下报价已完成或失效"),
        "orderInformation": MessageLookupByLibrary.simpleMessage("订单信息"),
        "orderListNumber": MessageLookupByLibrary.simpleMessage("订单号"),
        "orderNotExist": MessageLookupByLibrary.simpleMessage("订单不存在"),
        "orderNumber": MessageLookupByLibrary.simpleMessage("订单编号"),
        "orderTime": MessageLookupByLibrary.simpleMessage("订单时间"),
        "orderType": MessageLookupByLibrary.simpleMessage("订单类型"),
        "ordinary": MessageLookupByLibrary.simpleMessage("普通"),
        "ornamentsCatalogue": MessageLookupByLibrary.simpleMessage("饰品目录"),
        "ornamentsTransaction": MessageLookupByLibrary.simpleMessage("饰品交易"),
        "other": MessageLookupByLibrary.simpleMessage("其他"),
        "otherPartyJoinSteamTime":
            MessageLookupByLibrary.simpleMessage("对方加入Steam日期："),
        "outPrint": MessageLookupByLibrary.simpleMessage("已售完"),
        "pageErrorRetryOrNot":
            MessageLookupByLibrary.simpleMessage("页面加载出错，是否重试？"),
        "pageInitError": MessageLookupByLibrary.simpleMessage("页面初始化错误"),
        "paintSeed": MessageLookupByLibrary.simpleMessage("图案模板"),
        "parsingOngoing": MessageLookupByLibrary.simpleMessage("解析中"),
        "parsingToPrepare": MessageLookupByLibrary.simpleMessage("解析"),
        "pay": MessageLookupByLibrary.simpleMessage("支付"),
        "payFailedPleaseRetry":
            MessageLookupByLibrary.simpleMessage("支付失败，请重新操作"),
        "paySolution": MessageLookupByLibrary.simpleMessage("Pay Solution"),
        "paySucSendOfferNotice": MessageLookupByLibrary.simpleMessage(
            "向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。"),
        "payTimeout": MessageLookupByLibrary.simpleMessage("支付超时"),
        "payTips": MessageLookupByLibrary.simpleMessage("支付提示"),
        "payType": MessageLookupByLibrary.simpleMessage("支付方式"),
        "payment": MessageLookupByLibrary.simpleMessage("付款"),
        "paymentSuccessful": MessageLookupByLibrary.simpleMessage("支付成功"),
        "personName": MessageLookupByLibrary.simpleMessage("姓名"),
        "personalCenter": MessageLookupByLibrary.simpleMessage("个人中心"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("手机号"),
        "piece": MessageLookupByLibrary.simpleMessage("件"),
        "pieceNumber": MessageLookupByLibrary.simpleMessage("件数"),
        "placeholderErrorBtn": MessageLookupByLibrary.simpleMessage("重新加载"),
        "placeholderErrorMsg": MessageLookupByLibrary.simpleMessage("没网了，刷新试试"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("无效内容"),
        "placeholderNoDataMsg": MessageLookupByLibrary.simpleMessage("暂无内容"),
        "placeholderNoNoticeMsg": MessageLookupByLibrary.simpleMessage("暂无通知"),
        "pleaseAdd": MessageLookupByLibrary.simpleMessage("请添加"),
        "pleaseBindOwnerBankCard":
            MessageLookupByLibrary.simpleMessage("请绑定持卡人本人的银行卡"),
        "pleaseCheckOrderStatus":
            MessageLookupByLibrary.simpleMessage("该订单无需操作，请确认状态"),
        "pleaseConfirmAllPrice":
            MessageLookupByLibrary.simpleMessage("请确认全部价格"),
        "pleaseConfirmToken":
            MessageLookupByLibrary.simpleMessage("请前往Steam令牌确认"),
        "pleaseDownloadAppToRevealOrders": MessageLookupByLibrary.simpleMessage(
            "您需要在有限的时间内接收饰品，请下载APP，即时查看订单状态"),
        "pleaseEnterTheCorrectInvitationCode":
            MessageLookupByLibrary.simpleMessage("请输入正确的邀请码"),
        "pleaseExchangeCode": MessageLookupByLibrary.simpleMessage("请输入兑换码"),
        "pleaseFillNextInfoBeforeSell":
            MessageLookupByLibrary.simpleMessage("上架饰品请先完善以下信息"),
        "pleaseFillSteamBeforeOperation":
            MessageLookupByLibrary.simpleMessage("您在操作前请先完善Steam信息"),
        "pleaseFillYourInfos": MessageLookupByLibrary.simpleMessage("请完善资料"),
        "pleaseFindReasonInOrderList":
            MessageLookupByLibrary.simpleMessage("请前往购买记录查看订单失败原因，支付金额原路退回。"),
        "pleaseFinishSetBeforeTransaction":
            MessageLookupByLibrary.simpleMessage("请在交易前完成以下设置"),
        "pleaseGoSteamConfirmBuyersJoinTime":
            MessageLookupByLibrary.simpleMessage(
                "请前往Steam APP确认此报价并仔细核对买家Steam注册时间"),
        "pleaseGotoWalletCheck":
            MessageLookupByLibrary.simpleMessage("请前往「我的钱包」查看"),
        "pleaseInputApiKey": MessageLookupByLibrary.simpleMessage("请输入API key"),
        "pleaseInputBankCardNumberWithLength": m15,
        "pleaseInputPhoneNumber":
            MessageLookupByLibrary.simpleMessage("请输入手机号"),
        "pleaseInputRealCodeVerification":
            MessageLookupByLibrary.simpleMessage("请输入正确验证码"),
        "pleaseInputRealPhoneNumber":
            MessageLookupByLibrary.simpleMessage("请输入正确手机号"),
        "pleaseInputURTradeUrl":
            MessageLookupByLibrary.simpleMessage("请输入交易链接"),
        "pleaseInputVerificationCode":
            MessageLookupByLibrary.simpleMessage("请输入验证码"),
        "pleaseInputWithdrawAmount":
            MessageLookupByLibrary.simpleMessage("请输入提现金额"),
        "pleaseInputYour": m16,
        "pleaseLogin": MessageLookupByLibrary.simpleMessage("请登录"),
        "pleaseManualSettingAPIKey":
            MessageLookupByLibrary.simpleMessage("API KEY未设置，请手动设置"),
        "pleaseOperationManual": MessageLookupByLibrary.simpleMessage("请手动设置"),
        "pleaseReTryBuy": MessageLookupByLibrary.simpleMessage("请重新购买"),
        "pleaseResponseTradeOfferInApp":
            MessageLookupByLibrary.simpleMessage("请前往app回应报价！"),
        "pleaseRetry": MessageLookupByLibrary.simpleMessage("请重试"),
        "pleaseSelectBankAgent":
            MessageLookupByLibrary.simpleMessage("请选择银行机构"),
        "pleaseSendTradeOfferInApp":
            MessageLookupByLibrary.simpleMessage("请前往app发送报价！"),
        "pleaseWaitForComing": MessageLookupByLibrary.simpleMessage("敬请期待"),
        "pleaseWaitOfferCheck":
            MessageLookupByLibrary.simpleMessage("报价状态核查中，请等待"),
        "preIncome": MessageLookupByLibrary.simpleMessage("预收益"),
        "price": MessageLookupByLibrary.simpleMessage("价格"),
        "priceModified": MessageLookupByLibrary.simpleMessage("已改价"),
        "privacyAgreement": MessageLookupByLibrary.simpleMessage("隐私声明"),
        "processing": MessageLookupByLibrary.simpleMessage("处理中"),
        "promptPayTip":
            MessageLookupByLibrary.simpleMessage("（请截图后前往支付，有效期15min）"),
        "propertyDescription": MessageLookupByLibrary.simpleMessage("属性描述"),
        "published": MessageLookupByLibrary.simpleMessage("已公开"),
        "purchaseDetails": MessageLookupByLibrary.simpleMessage("求购详情"),
        "purchaser": m17,
        "querying": MessageLookupByLibrary.simpleMessage("查询中"),
        "quickSellProcess": MessageLookupByLibrary.simpleMessage("快速出售流程"),
        "quickSellProcessInfoFirst":
            MessageLookupByLibrary.simpleMessage("1.买家发布求购信息；"),
        "quickSellProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4.买家回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。"),
        "quickSellProcessInfoSecond":
            MessageLookupByLibrary.simpleMessage("2.CS2GO冻结买家求购价值同等余额；"),
        "quickSellProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3.卖家在CS2GO APP内向买家发起Steam交易报价；"),
        "quotationAssistant": MessageLookupByLibrary.simpleMessage("报价助手"),
        "quotationAssistantRemindMsg":
            MessageLookupByLibrary.simpleMessage("发货和收货请核对对方Steam信息一致！！！"),
        "rankingDecrease": MessageLookupByLibrary.simpleMessage("降幅榜"),
        "rankingIncrease": MessageLookupByLibrary.simpleMessage("涨幅榜"),
        "rankingSteamDiscount":
            MessageLookupByLibrary.simpleMessage("Steam折扣榜"),
        "realIncome": MessageLookupByLibrary.simpleMessage("实际收入"),
        "receiveGoodsNoConfirmSteamJoinTime":
            MessageLookupByLibrary.simpleMessage("收货无需确认注册日期"),
        "receiveGoodsOrder": MessageLookupByLibrary.simpleMessage("收货订单"),
        "recentOrderNumbers": m18,
        "recentOrders": MessageLookupByLibrary.simpleMessage("最近交易"),
        "recently": MessageLookupByLibrary.simpleMessage("最近"),
        "recentlySevenDays": MessageLookupByLibrary.simpleMessage("最近7天"),
        "recentlySixtyDays": MessageLookupByLibrary.simpleMessage("最近60天"),
        "recentlyThirtyDays": MessageLookupByLibrary.simpleMessage("最近30天"),
        "rechargeLog": MessageLookupByLibrary.simpleMessage("充值记录"),
        "rechargeNote": MessageLookupByLibrary.simpleMessage("充值须知"),
        "rechargeNote1": MessageLookupByLibrary.simpleMessage(
            "1.充值余额为不可提现余额，只能用于饰品购买和求购，不可用于提现。"),
        "rechargeNote1Us":
            MessageLookupByLibrary.simpleMessage("1.每单充值不收取任何来自CS2GO的手续费"),
        "rechargeNote2": m19,
        "rechargeNote2Us": m20,
        "rechargeNote3":
            MessageLookupByLibrary.simpleMessage("3.充值退款将收取充值金额的1%作为退款服务费。"),
        "rechargeNote3Us": MessageLookupByLibrary.simpleMessage("3.余额不可提现"),
        "rechargeNote4":
            MessageLookupByLibrary.simpleMessage("4.充值如遇到问题，请联系客服"),
        "recommendPrice": MessageLookupByLibrary.simpleMessage("推荐定价"),
        "recommendSection": MessageLookupByLibrary.simpleMessage("套装推荐"),
        "recommendSectionTitle":
            MessageLookupByLibrary.simpleMessage("最专业的CSGO饰品套装搭配"),
        "reconfirm": MessageLookupByLibrary.simpleMessage("重新确认"),
        "recordExchange": MessageLookupByLibrary.simpleMessage("兑换记录"),
        "redeemCode": MessageLookupByLibrary.simpleMessage("兑换码"),
        "referencePrice": MessageLookupByLibrary.simpleMessage("参考价："),
        "referencePrices": MessageLookupByLibrary.simpleMessage("参考价格"),
        "refresh": MessageLookupByLibrary.simpleMessage("刷新"),
        "refreshCompleteText": MessageLookupByLibrary.simpleMessage("刷新成功"),
        "refreshFailedText": MessageLookupByLibrary.simpleMessage("刷新失败"),
        "refreshingText": MessageLookupByLibrary.simpleMessage("刷新中…"),
        "refund": MessageLookupByLibrary.simpleMessage("退款"),
        "registrationTimeSteam":
            MessageLookupByLibrary.simpleMessage("Steam注册时间："),
        "releaseWantSuc": MessageLookupByLibrary.simpleMessage("发布求购成功"),
        "reminderDelay": MessageLookupByLibrary.simpleMessage("资料的公开存在延迟"),
        "replaceBindPhoneDescribe":
            MessageLookupByLibrary.simpleMessage("请验证您需要更换的手机号"),
        "requestCancelled": MessageLookupByLibrary.simpleMessage("请求已取消"),
        "resendCode": MessageLookupByLibrary.simpleMessage("重新发送"),
        "reset": MessageLookupByLibrary.simpleMessage("重置"),
        "responseOffer": MessageLookupByLibrary.simpleMessage("回应报价"),
        "revealOrders": MessageLookupByLibrary.simpleMessage("打开订单"),
        "rushPurchase": MessageLookupByLibrary.simpleMessage("抢购"),
        "salesStatisticsInTheLastSevenDays":
            MessageLookupByLibrary.simpleMessage("最近7天出售统计"),
        "save": MessageLookupByLibrary.simpleMessage("保存"),
        "saveFailed": MessageLookupByLibrary.simpleMessage("保存失败"),
        "saveSuccess": MessageLookupByLibrary.simpleMessage("保存成功"),
        "scanQRCodeToPay": MessageLookupByLibrary.simpleMessage("手机扫描二维码支付"),
        "screenBtn": MessageLookupByLibrary.simpleMessage("筛选"),
        "searchHistory": MessageLookupByLibrary.simpleMessage("搜索历史"),
        "secondKillVenue": MessageLookupByLibrary.simpleMessage("秒杀会场"),
        "selectDownTheShelvesGoods":
            MessageLookupByLibrary.simpleMessage("请选择需要下架的饰品"),
        "selectGoodsToSell": MessageLookupByLibrary.simpleMessage("请选择需要上架的饰品"),
        "selectNeedChangePriceGoods":
            MessageLookupByLibrary.simpleMessage("请选择需要改价的饰品"),
        "selectSupplyGoods": MessageLookupByLibrary.simpleMessage("请选择供应的物品"),
        "selectionCleaned": MessageLookupByLibrary.simpleMessage("已清空选中物品"),
        "sellCountLimited": MessageLookupByLibrary.simpleMessage("已超过在售数量限制"),
        "sellEarningsTips": m21,
        "sellError": MessageLookupByLibrary.simpleMessage("出售失败"),
        "sellGoodsOrder": MessageLookupByLibrary.simpleMessage("发货订单"),
        "sellOrder": MessageLookupByLibrary.simpleMessage("出售订单"),
        "sellSuc": MessageLookupByLibrary.simpleMessage("出售成功"),
        "seller": MessageLookupByLibrary.simpleMessage("卖家"),
        "sellerAccountError": MessageLookupByLibrary.simpleMessage("卖家账号异常"),
        "sellerCancelOrder": MessageLookupByLibrary.simpleMessage("卖家取消订单"),
        "sellerCancelTrade": MessageLookupByLibrary.simpleMessage("卖家取消报价"),
        "sellerConfirm": MessageLookupByLibrary.simpleMessage("卖家确认"),
        "sellerJoinSteam": MessageLookupByLibrary.simpleMessage("卖家加入Steam："),
        "sellerMsg": MessageLookupByLibrary.simpleMessage("卖家信息"),
        "sellerShipTimeout": MessageLookupByLibrary.simpleMessage("卖家发货超时"),
        "sellerTradeoffer": MessageLookupByLibrary.simpleMessage("卖家报价"),
        "selling": MessageLookupByLibrary.simpleMessage("正在售卖"),
        "sellingGoods": MessageLookupByLibrary.simpleMessage("售卖"),
        "sellingThird": MessageLookupByLibrary.simpleMessage("在售"),
        "sendEmail": MessageLookupByLibrary.simpleMessage("发送邮件"),
        "sendError": MessageLookupByLibrary.simpleMessage("发货失败"),
        "sendOffer": MessageLookupByLibrary.simpleMessage("发送报价"),
        "sendOfferSuc": MessageLookupByLibrary.simpleMessage("报价发送成功"),
        "sendOfferSucNotice":
            MessageLookupByLibrary.simpleMessage("请等待卖家回应报价，后续无需再确认。"),
        "sendSucAndThirtyMinutesToConfirm":
            MessageLookupByLibrary.simpleMessage(
                "报价发送成功，需要您30分钟内前往Steam令牌确认，否则取消您的供应权限。"),
        "sendTradeFrequentlyPleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage("发送报价过于频繁或待处理报价过多，请稍后再试。"),
        "sendTradeOffer": MessageLookupByLibrary.simpleMessage("发送报价"),
        "sendTradeOfferFailedRetryOrNot":
            MessageLookupByLibrary.simpleMessage("报价发送失败，是否重试？"),
        "sendTradeOfferTimeout": MessageLookupByLibrary.simpleMessage("发起报价超时"),
        "sendTradeSuccess": MessageLookupByLibrary.simpleMessage("发送报价成功"),
        "sendingTrade": MessageLookupByLibrary.simpleMessage("发送报价中"),
        "serverNoResponse": MessageLookupByLibrary.simpleMessage("服务器无响应"),
        "serviceCharge": MessageLookupByLibrary.simpleMessage("手续费"),
        "serviceFee": MessageLookupByLibrary.simpleMessage("服务费"),
        "setPrice": MessageLookupByLibrary.simpleMessage("设置价格"),
        "setting": MessageLookupByLibrary.simpleMessage("设置"),
        "settingAbout": MessageLookupByLibrary.simpleMessage("关于"),
        "settingAccount": MessageLookupByLibrary.simpleMessage("账号设置"),
        "settingLanguage": MessageLookupByLibrary.simpleMessage("语言"),
        "settingNow": MessageLookupByLibrary.simpleMessage("立即设置"),
        "settingPublic": MessageLookupByLibrary.simpleMessage("设置公开"),
        "settingPush": MessageLookupByLibrary.simpleMessage("消息推送"),
        "sevenSendSucRate": MessageLookupByLibrary.simpleMessage("7天发货成功率"),
        "sevenSendTime": MessageLookupByLibrary.simpleMessage("7天平均发货时间"),
        "shareActiveLink": MessageLookupByLibrary.simpleMessage("已复制网址到粘贴板"),
        "shelvesActTasted": MessageLookupByLibrary.simpleMessage("下架饰品"),
        "shelvesTasted": MessageLookupByLibrary.simpleMessage("上架饰品"),
        "shopForbidden": MessageLookupByLibrary.simpleMessage("店铺封禁"),
        "shopForbiddenGoodsInvisibleAndCannotSell":
            MessageLookupByLibrary.simpleMessage("店铺已封禁，已上架物品不会进行展示，无法上架新物品"),
        "shopOffLineShowMsg": MessageLookupByLibrary.simpleMessage(
            "店铺离线时，您自售中的饰品将被隐藏且无法购买，已付款的饰品不受影响"),
        "shopOffline": MessageLookupByLibrary.simpleMessage("店铺离线"),
        "shopOfflineAreYouSureSell":
            MessageLookupByLibrary.simpleMessage("店铺已离线，上架物品不会进行展示，是否继续上架？"),
        "showWithdrawLog": MessageLookupByLibrary.simpleMessage("查看提现记录"),
        "sizer": MessageLookupByLibrary.simpleMessage("筛选器"),
        "skinNumber": MessageLookupByLibrary.simpleMessage("皮肤编号"),
        "skip": MessageLookupByLibrary.simpleMessage("跳过"),
        "skipSteamSetting": MessageLookupByLibrary.simpleMessage("跳过Steam设置"),
        "slogan": MessageLookupByLibrary.simpleMessage("CS2GO是一个方便、安全的物品交易平台。"),
        "slowerSellPrice": MessageLookupByLibrary.simpleMessage("较慢出售价格"),
        "slowestSellPrice": MessageLookupByLibrary.simpleMessage("极慢出售价格"),
        "soldOut": MessageLookupByLibrary.simpleMessage("已售"),
        "split": MessageLookupByLibrary.simpleMessage("展开"),
        "startLater": MessageLookupByLibrary.simpleMessage("后开始"),
        "steamAccountError":
            MessageLookupByLibrary.simpleMessage("Steam账号无法交易"),
        "steamAccountNotMatch":
            MessageLookupByLibrary.simpleMessage("Steam账号不符，请重新验证"),
        "steamAccountNotTrade":
            MessageLookupByLibrary.simpleMessage("您的Steam账号无法交易"),
        "steamAccountNotTradeDesc":
            MessageLookupByLibrary.simpleMessage("您的Steam账号无法交易，点击查看详情"),
        "steamApiKeyError":
            MessageLookupByLibrary.simpleMessage("Steam API key 失效"),
        "steamApiKeyErrorDescribe": MessageLookupByLibrary.simpleMessage(
            "你的API key已失效，请及时更新 API key，避免交易失败"),
        "steamConfig": MessageLookupByLibrary.simpleMessage("设置 Steam"),
        "steamCookieExpiredError":
            MessageLookupByLibrary.simpleMessage("Steam登录已过期，请重新登录"),
        "steamIncompleteInformation":
            MessageLookupByLibrary.simpleMessage("Steam信息不完善"),
        "steamInfoNoPublic":
            MessageLookupByLibrary.simpleMessage("Steam 信息未公开"),
        "steamInfoNoPublicDescribe": MessageLookupByLibrary.simpleMessage(
            "你的Steam 信息未公开，请及时更新公开设置，避免交易失败"),
        "steamInventoryNotExists":
            MessageLookupByLibrary.simpleMessage("Steam饰品不存在"),
        "steamInventoryPrivate":
            MessageLookupByLibrary.simpleMessage("Steam库存未公开"),
        "steamMarket": MessageLookupByLibrary.simpleMessage("Steam 市场"),
        "steamOriginPrice": MessageLookupByLibrary.simpleMessage("Steam原价"),
        "steamPerfectInformation":
            MessageLookupByLibrary.simpleMessage("完善Steam信息"),
        "steamPrice": MessageLookupByLibrary.simpleMessage("Steam定价"),
        "steamReferencePrice": MessageLookupByLibrary.simpleMessage("Steam参考价"),
        "steamRegisterTimeUnavailable":
            MessageLookupByLibrary.simpleMessage("无法获取Steam注册时间"),
        "steamTradeUrlError":
            MessageLookupByLibrary.simpleMessage("Steam 交易链接失效"),
        "steamTradeUrlErrorDescribe":
            MessageLookupByLibrary.simpleMessage("你的交易链接已失效，请及时更新交易链接，避免交易失败"),
        "steamUnableToTrade": MessageLookupByLibrary.simpleMessage("Steam无法交易"),
        "steamUnableToTradeShowMsg":
            MessageLookupByLibrary.simpleMessage("Steam无法交易/未绑定令牌，无法开启店铺"),
        "step": MessageLookupByLibrary.simpleMessage("步骤"),
        "step1Info":
            MessageLookupByLibrary.simpleMessage("添加您的Steam交易URL以便卖家发货到您的库存"),
        "step1Title": MessageLookupByLibrary.simpleMessage("通过Steam登录"),
        "step2Info": MessageLookupByLibrary.simpleMessage("在CS2GO选择您感兴趣的饰品"),
        "step2Title": MessageLookupByLibrary.simpleMessage("评估和选择饰品"),
        "step3Info": MessageLookupByLibrary.simpleMessage("通过多种渠道支付饰品费用"),
        "step4Info":
            MessageLookupByLibrary.simpleMessage("卖家将在12h内发货至您的STEAM库存"),
        "step4Title": MessageLookupByLibrary.simpleMessage("卖家发货"),
        "stickerConfirmTips": MessageLookupByLibrary.simpleMessage(
            "卖家需要确保上架后饰品印花信息与库存一致，发货前刮印花行为会导致账号被封禁"),
        "stickers": MessageLookupByLibrary.simpleMessage("印花"),
        "stickersAbrasion": MessageLookupByLibrary.simpleMessage("印花磨损"),
        "storeStatus": MessageLookupByLibrary.simpleMessage("店铺状态"),
        "submitFailedPleaseRetryOrContactCS":
            MessageLookupByLibrary.simpleMessage("提交失败，请重试或联系客服。"),
        "submittedAndWillTransferredAfterDays": m22,
        "success": MessageLookupByLibrary.simpleMessage("成功"),
        "successDownTheShelvesResultNumberNotice": m23,
        "successfulExchange": MessageLookupByLibrary.simpleMessage("兑换成功"),
        "supplyAndSendOffer": MessageLookupByLibrary.simpleMessage("供应，发起报价"),
        "supplyError": MessageLookupByLibrary.simpleMessage("供应失败"),
        "supplyOrder": MessageLookupByLibrary.simpleMessage("供应订单"),
        "supplySuc": MessageLookupByLibrary.simpleMessage("供应成功"),
        "supplyViolation": MessageLookupByLibrary.simpleMessage("供应封禁"),
        "sureLogOut": MessageLookupByLibrary.simpleMessage("确定登出吗?"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("组件"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("首页"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("商城"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("我的"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("库存"),
        "takeOut": MessageLookupByLibrary.simpleMessage("取出中"),
        "takeOutSteam": MessageLookupByLibrary.simpleMessage("取出到Steam"),
        "takeOutTitle": MessageLookupByLibrary.simpleMessage(
            "正在给您的steam账号发送交易报价，发送后请及时回应报价"),
        "takeOutaccessories": MessageLookupByLibrary.simpleMessage("取出饰品"),
        "takenOut": MessageLookupByLibrary.simpleMessage("已取出"),
        "terminalWantFail": MessageLookupByLibrary.simpleMessage("终止求购失败"),
        "terminationWant": MessageLookupByLibrary.simpleMessage("终止求购"),
        "testTwoParameters": m24,
        "thirtySendSucRate": MessageLookupByLibrary.simpleMessage("30天发货成功率"),
        "thirtySendTime": MessageLookupByLibrary.simpleMessage("30天平均发货时间"),
        "time": MessageLookupByLibrary.simpleMessage("时间"),
        "timeUnitHour": MessageLookupByLibrary.simpleMessage("小时"),
        "timeUnitMinute": MessageLookupByLibrary.simpleMessage("分钟"),
        "timeUnitSecond": MessageLookupByLibrary.simpleMessage("秒"),
        "tips": MessageLookupByLibrary.simpleMessage("提示"),
        "tipsUserBindTradeUrl": MessageLookupByLibrary.simpleMessage(
            "我们需要您的Steam交易链接才能将您购买的物品发送给您"),
        "tipsZeroBuyActivityGiveUp":
            MessageLookupByLibrary.simpleMessage("返回，视为您放弃本次“0元购”活动"),
        "toSellOrderLookFailReason":
            MessageLookupByLibrary.simpleMessage("请前往出售记录查看订单失败原因。"),
        "toSteamConfirm": MessageLookupByLibrary.simpleMessage("前往Steam令牌确认"),
        "toTheShelves": MessageLookupByLibrary.simpleMessage("上架"),
        "toTheShelvesConfirm": MessageLookupByLibrary.simpleMessage("上架确认"),
        "toTheShelvesResultNumberNotice": m25,
        "today": MessageLookupByLibrary.simpleMessage("今日"),
        "todayGoodPrice": MessageLookupByLibrary.simpleMessage("更低价"),
        "tooManyWithdraw": MessageLookupByLibrary.simpleMessage("当日提现次数已达上限"),
        "tooMuchBuyOrderPleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage("当前存在购买订单过多，请稍后再试。"),
        "tooMuchOrderWaitingPay":
            MessageLookupByLibrary.simpleMessage("当前购买待支付订单过多，无法发起新的购买订单。"),
        "tooMuchOrderWaitingSendTrade":
            MessageLookupByLibrary.simpleMessage("当前等待报价订单过多，无法发起新的购买订单。"),
        "totalGoodsNumber": m26,
        "totalPrice": MessageLookupByLibrary.simpleMessage("总价"),
        "totalSell": MessageLookupByLibrary.simpleMessage("共售出"),
        "totalToPay": MessageLookupByLibrary.simpleMessage("总支付"),
        "tradeAfterFillSteamInfoInMyPageContinue":
            MessageLookupByLibrary.simpleMessage(
                "完善Steam信息为交易的前提，可在「我的」页面下方继续设置"),
        "tradeEnd": MessageLookupByLibrary.simpleMessage("交易结束"),
        "tradeError": MessageLookupByLibrary.simpleMessage("交易异常"),
        "tradeLinkApiKeyFail":
            MessageLookupByLibrary.simpleMessage("获取交易链接 / API KEy失败"),
        "tradeLinkApiKeySuccess":
            MessageLookupByLibrary.simpleMessage("获取交易链接 / API KEy 成功"),
        "tradeNoticePush": MessageLookupByLibrary.simpleMessage("交易消息推送"),
        "tradeOfferCenterAutoOpenTip":
            MessageLookupByLibrary.simpleMessage("当前有待发货或待收货报价时，自动弹出报价中心"),
        "tradeOfferCenterTip1":
            MessageLookupByLibrary.simpleMessage("1.请在令牌确认时核对steam注册日期"),
        "tradeOfferCenterTip2":
            MessageLookupByLibrary.simpleMessage("2.报价检测会有延时，处理完请耐心等待"),
        "tradeOfferHandle": MessageLookupByLibrary.simpleMessage("报价处理"),
        "tradeOfferHandledPleaseWaitUpdate":
            MessageLookupByLibrary.simpleMessage("报价已处理，请等待状态更新"),
        "tradeOfferWaitSend": MessageLookupByLibrary.simpleMessage("报价待发送"),
        "tradeOfferWaitSendDescribe":
            MessageLookupByLibrary.simpleMessage("当前有购买报价待发送，是否发起报价？"),
        "tradeOffersProcessing": MessageLookupByLibrary.simpleMessage("正在处理报价"),
        "tradeSuc": MessageLookupByLibrary.simpleMessage("交易成功"),
        "tradeUrlSteam": MessageLookupByLibrary.simpleMessage("Steam 交易链接"),
        "transactionBasicProcess":
            MessageLookupByLibrary.simpleMessage("交易基本流程"),
        "transactionProcessCS2GO":
            MessageLookupByLibrary.simpleMessage("CS2GO交易流程"),
        "transactionProcessInfoFirst":
            MessageLookupByLibrary.simpleMessage("1.卖家从Steam库存上架；"),
        "transactionProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4.卖价回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。"),
        "transactionProcessInfoSecond":
            MessageLookupByLibrary.simpleMessage("2.买家付款到CS2GO；"),
        "transactionProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3.买家在CS2GO App内给卖家发起Steam交易报价；"),
        "transactionSuspendWait":
            MessageLookupByLibrary.simpleMessage("交易暂挂中，请耐心等待"),
        "trendRank": MessageLookupByLibrary.simpleMessage("趋势排行"),
        "turnToConfirm": MessageLookupByLibrary.simpleMessage("前往令牌确认"),
        "turnToSteamSend": MessageLookupByLibrary.simpleMessage("前往Steam发货"),
        "turnonShop": MessageLookupByLibrary.simpleMessage("打开店铺"),
        "type": MessageLookupByLibrary.simpleMessage("类型"),
        "unitPrice": MessageLookupByLibrary.simpleMessage("单价"),
        "unknownError": MessageLookupByLibrary.simpleMessage("未知错误"),
        "unknownOrderType": MessageLookupByLibrary.simpleMessage("未知订单类型"),
        "unknownWay": MessageLookupByLibrary.simpleMessage("未知方式"),
        "unpublished": MessageLookupByLibrary.simpleMessage("未公开"),
        "updateNow": MessageLookupByLibrary.simpleMessage("立即更新"),
        "usHomeIntroduce": MessageLookupByLibrary.simpleMessage("全网好价尽在CS2GO"),
        "useNewBankCardToWithdraw":
            MessageLookupByLibrary.simpleMessage("使用新银行卡提现"),
        "userAgreement": MessageLookupByLibrary.simpleMessage("服务条款"),
        "versionUpdate": MessageLookupByLibrary.simpleMessage("版本更新"),
        "viewing": MessageLookupByLibrary.simpleMessage("3D检视"),
        "visitedPageDoesNotExist":
            MessageLookupByLibrary.simpleMessage("访问的页面不存在"),
        "waitAMoment": MessageLookupByLibrary.simpleMessage("检视图请求已发起，请耐心等待"),
        "waitBuyerOffer": MessageLookupByLibrary.simpleMessage("等待买家报价"),
        "waitBuyerPay": MessageLookupByLibrary.simpleMessage("等待买家支付"),
        "waitBuyerReceive": MessageLookupByLibrary.simpleMessage("等待买家收货"),
        "waitOffer": MessageLookupByLibrary.simpleMessage("等待报价"),
        "waitPay": MessageLookupByLibrary.simpleMessage("等待支付"),
        "waitReceive": MessageLookupByLibrary.simpleMessage("等待收货"),
        "waitSellerSend": MessageLookupByLibrary.simpleMessage("等待卖家发货"),
        "waitSend": MessageLookupByLibrary.simpleMessage("等待发货"),
        "waitYouConfirmOffer": MessageLookupByLibrary.simpleMessage("等待您确认报价"),
        "waitYourOffer": MessageLookupByLibrary.simpleMessage("等待您报价"),
        "waitYourReceive": MessageLookupByLibrary.simpleMessage("等待您收货"),
        "waitYourSend": MessageLookupByLibrary.simpleMessage("等待您发货"),
        "waitingBuyerResponseOffer":
            MessageLookupByLibrary.simpleMessage("等待买家回应报价"),
        "waitingForPayCode": MessageLookupByLibrary.simpleMessage("等待获取付款码"),
        "waitingMore": MessageLookupByLibrary.simpleMessage("再等等"),
        "waitingSellerOffer": MessageLookupByLibrary.simpleMessage("等待卖家发送报价"),
        "waitingSellerResponseOffer":
            MessageLookupByLibrary.simpleMessage("等待卖家回应报价"),
        "waitingToPay": MessageLookupByLibrary.simpleMessage("等待您支付"),
        "waitingYouConfirmToken":
            MessageLookupByLibrary.simpleMessage("等待您确认令牌"),
        "waitingYouResponseOffer":
            MessageLookupByLibrary.simpleMessage("等待您回应报价"),
        "walletOrderDetail": MessageLookupByLibrary.simpleMessage("明细"),
        "walletOrderInputMoney":
            MessageLookupByLibrary.simpleMessage("请输入充值金额"),
        "walletOrderLookRechargeList":
            MessageLookupByLibrary.simpleMessage("查看充值记录"),
        "walletOrderRecharge": MessageLookupByLibrary.simpleMessage("充值"),
        "walletOrderWithdrawal": MessageLookupByLibrary.simpleMessage("提现"),
        "wantError": MessageLookupByLibrary.simpleMessage("求购失败"),
        "wantExpirePleaseReload":
            MessageLookupByLibrary.simpleMessage("求购信息已过期，请刷新页面"),
        "wantFrozenAmount": MessageLookupByLibrary.simpleMessage("件饰品，冻结金额"),
        "wantHadEndBalanceHadThaw":
            MessageLookupByLibrary.simpleMessage("求购已终止，余额已解冻"),
        "wantInstructions": MessageLookupByLibrary.simpleMessage("求购须知"),
        "wantLaunch": MessageLookupByLibrary.simpleMessage("发起求购"),
        "wantNoticeFirst": m27,
        "wantNoticeFirstSuffix":
            MessageLookupByLibrary.simpleMessage("否则扣除2%求购金额给卖家作为补偿。"),
        "wantNoticeSecond":
            MessageLookupByLibrary.simpleMessage("2.请不要修改和取消报价，将导致永久封禁求购功能。"),
        "wantNoticeThird":
            MessageLookupByLibrary.simpleMessage("3.请合理使用求购功能，避免频繁发起和取消求购。"),
        "wantNum": MessageLookupByLibrary.simpleMessage("求购数量"),
        "wantOrder": MessageLookupByLibrary.simpleMessage("求购订单"),
        "wantPrice": MessageLookupByLibrary.simpleMessage("求购价格"),
        "wantRecords": MessageLookupByLibrary.simpleMessage("求购记录"),
        "wantStopCompensateProvide":
            MessageLookupByLibrary.simpleMessage("已退款 - 补偿供应方2%"),
        "wantSuc": MessageLookupByLibrary.simpleMessage("求购成功"),
        "wantSupply": MessageLookupByLibrary.simpleMessage("求购供应"),
        "wantToBuy": MessageLookupByLibrary.simpleMessage("我要求购"),
        "wantTotalPrice": MessageLookupByLibrary.simpleMessage("求购总价"),
        "wantUnitPrice": MessageLookupByLibrary.simpleMessage("求购单价"),
        "wanting": MessageLookupByLibrary.simpleMessage("正在求购"),
        "weaponMall": MessageLookupByLibrary.simpleMessage("饰品商城"),
        "web2dView": MessageLookupByLibrary.simpleMessage("2D检视"),
        "webAbrasion": m28,
        "webActivityCumulativeRecharge":
            MessageLookupByLibrary.simpleMessage("累计充值奖"),
        "webActivityFreeLottery":
            MessageLookupByLibrary.simpleMessage("CSGO皮肤免费抽奖"),
        "webActivityLotteryRulesFifth":
            MessageLookupByLibrary.simpleMessage("5.本次活动最终解释权归CS2GO所有"),
        "webActivityLotteryRulesFirst":
            MessageLookupByLibrary.simpleMessage("1.每日每人可获得一次抽奖机会"),
        "webActivityLotteryRulesFourth":
            MessageLookupByLibrary.simpleMessage("4.中奖的奖品仅在活动期间内有效"),
        "webActivityLotteryRulesSecond":
            MessageLookupByLibrary.simpleMessage("2.绑定他人邀请码可获得一次抽奖机会"),
        "webActivityLotteryRulesThird": MessageLookupByLibrary.simpleMessage(
            "3.每邀请一个用户额外获得一次抽奖机会（增加抽奖次数不超过20次）"),
        "webActivityRules": MessageLookupByLibrary.simpleMessage("活动规则"),
        "webAwardRecord": MessageLookupByLibrary.simpleMessage("中奖记录"),
        "webBankSlip": MessageLookupByLibrary.simpleMessage("流水单号"),
        "webBannerShareIntroduceTitle":
            MessageLookupByLibrary.simpleMessage("CS2GO 新功能"),
        "webBind": MessageLookupByLibrary.simpleMessage("绑定"),
        "webCS2GOPlatform":
            MessageLookupByLibrary.simpleMessage("CS2GO Steam饰品交易平台"),
        "webCancelCollection": MessageLookupByLibrary.simpleMessage("取消收藏成功"),
        "webCancelFocus": MessageLookupByLibrary.simpleMessage("取消关注成功"),
        "webChangePhoneNumber": MessageLookupByLibrary.simpleMessage("更换手机号"),
        "webClose": MessageLookupByLibrary.simpleMessage("关闭"),
        "webCollectionSuccess": MessageLookupByLibrary.simpleMessage("收藏成功"),
        "webComeBackTomorrowGetOnceTime":
            MessageLookupByLibrary.simpleMessage("明天再来吧，每日1次哟"),
        "webCongratulationsOnGetting":
            MessageLookupByLibrary.simpleMessage("恭喜您！获得武器名称"),
        "webCopy": MessageLookupByLibrary.simpleMessage("复制"),
        "webCopyFail": MessageLookupByLibrary.simpleMessage("复制失败"),
        "webCopySuccess": MessageLookupByLibrary.simpleMessage("复制成功"),
        "webDealMoney": MessageLookupByLibrary.simpleMessage("应付"),
        "webDesc": MessageLookupByLibrary.simpleMessage(
            "CS2GO 饰品交易平台，更便捷，更便宜，更安全的饰品交易平台，买饰品来2GO"),
        "webDownloadApp": MessageLookupByLibrary.simpleMessage("扫码下载"),
        "webDownloadLotteryPrizeAtNow":
            MessageLookupByLibrary.simpleMessage("下载CS2GO，立刻抽取免费奖品"),
        "webDownloadNow": MessageLookupByLibrary.simpleMessage("立即下载"),
        "webFasterCheaperSafer":
            MessageLookupByLibrary.simpleMessage("更快、更便宜、更安全"),
        "webFinishedText": MessageLookupByLibrary.simpleMessage("没有更多数据了"),
        "webFocusSuccess": MessageLookupByLibrary.simpleMessage("关注成功"),
        "webGetItByCumulativeRechargeTen":
            MessageLookupByLibrary.simpleMessage("累计充值＞฿10 即可领取"),
        "webGetItByShare": MessageLookupByLibrary.simpleMessage("分享领取"),
        "webGetItNow": MessageLookupByLibrary.simpleMessage("立即领取"),
        "webGoNow": MessageLookupByLibrary.simpleMessage("立即前往"),
        "webGoodLuck": MessageLookupByLibrary.simpleMessage("运气真好！"),
        "webHadReceive": MessageLookupByLibrary.simpleMessage("已领取"),
        "webHadSelect": MessageLookupByLibrary.simpleMessage("已选择"),
        "webInputInviteCodeGetOneTime":
            MessageLookupByLibrary.simpleMessage("填写邀请码 您和您的朋友各获得一次邀请机会"),
        "webInputRechargeAmount":
            MessageLookupByLibrary.simpleMessage("请输入购买金额"),
        "webInviteFriend": MessageLookupByLibrary.simpleMessage("邀请好友"),
        "webInviteFriendGetLotteryTime":
            MessageLookupByLibrary.simpleMessage("邀请好友，获取抽奖机会"),
        "webLoadErrorText": MessageLookupByLibrary.simpleMessage("加载失败"),
        "webLoadingText": MessageLookupByLibrary.simpleMessage("加载中…"),
        "webLoginAndInputInviteCodeAddOnce":
            MessageLookupByLibrary.simpleMessage("登录后填写邀请码，您和您的朋友抽奖次数+1"),
        "webLoosingText": MessageLookupByLibrary.simpleMessage("松开开始刷新数据"),
        "webLottery": MessageLookupByLibrary.simpleMessage("抽奖"),
        "webLotteryNoMoreTimes": MessageLookupByLibrary.simpleMessage("次数已用尽"),
        "webLotteryTimes": MessageLookupByLibrary.simpleMessage("剩余次数"),
        "webOk": MessageLookupByLibrary.simpleMessage("好的"),
        "webPaidMyDues": MessageLookupByLibrary.simpleMessage("我已支付"),
        "webPaintSeed": m29,
        "webPayMethods": MessageLookupByLibrary.simpleMessage("支付渠道"),
        "webPaymentIntroduced": MessageLookupByLibrary.simpleMessage(
            "付款后5分钟内请前往CS2GO  APP发送报价，发送报价成功后卖家在12小时内发货"),
        "webPaymentMethod": MessageLookupByLibrary.simpleMessage("选择支付方式"),
        "webPhoneNotBind": MessageLookupByLibrary.simpleMessage("未绑定"),
        "webPleaseInputInviteCode":
            MessageLookupByLibrary.simpleMessage("请输入邀请码"),
        "webPleaseLogin": MessageLookupByLibrary.simpleMessage("请登录"),
        "webPrizeProviding": MessageLookupByLibrary.simpleMessage("发放中"),
        "webPrizeWaitProvide": MessageLookupByLibrary.simpleMessage("等待发放"),
        "webPullingText": MessageLookupByLibrary.simpleMessage("下拉刷新"),
        "webReceive": MessageLookupByLibrary.simpleMessage("领取"),
        "webReceiveFailed": MessageLookupByLibrary.simpleMessage("领取失败"),
        "webReceiveSuccess": MessageLookupByLibrary.simpleMessage("领取成功"),
        "webRecharge": MessageLookupByLibrary.simpleMessage("充值"),
        "webRechargeAmount": MessageLookupByLibrary.simpleMessage("购买金额"),
        "webRechargePrice": MessageLookupByLibrary.simpleMessage("充值金额"),
        "webRechargeState": MessageLookupByLibrary.simpleMessage("状态"),
        "webRegain": MessageLookupByLibrary.simpleMessage("重新获取"),
        "webRegistrationTimeSteam":
            MessageLookupByLibrary.simpleMessage("Steam 注册时间"),
        "webRestsSet": MessageLookupByLibrary.simpleMessage("其他设置"),
        "webScanCode": MessageLookupByLibrary.simpleMessage("【扫码可快速完成验证哦】"),
        "webSelect": MessageLookupByLibrary.simpleMessage("选择"),
        "webSelectOneFromThree": MessageLookupByLibrary.simpleMessage("三选一"),
        "webSellOnCS2GOMinimumHandlingCharge":
            MessageLookupByLibrary.simpleMessage("卖CSGO皮肤就上CS2GO，手续费全世界最低"),
        "webSeller": MessageLookupByLibrary.simpleMessage("卖家"),
        "webSendOfferPayAttentionToCheck":
            MessageLookupByLibrary.simpleMessage("正在发送报价，请您注意查收"),
        "webSendWelfare": MessageLookupByLibrary.simpleMessage("福利大放送!!"),
        "webShareGoodNewsToFriend":
            MessageLookupByLibrary.simpleMessage("快把这个好消息分享给朋友吧"),
        "webSkinNumber": m30,
        "webSteamDescrip": MessageLookupByLibrary.simpleMessage("Steam 交易状态"),
        "webSteamMsgDefect": MessageLookupByLibrary.simpleMessage("Steam信息不完整"),
        "webSteamMsgDefectUnableToCollect":
            MessageLookupByLibrary.simpleMessage("您的Steam信息不完整，无法领取，请前往补全"),
        "webStoreClose": MessageLookupByLibrary.simpleMessage("关闭"),
        "webStoreOpen": MessageLookupByLibrary.simpleMessage("开启"),
        "webSuccessText": MessageLookupByLibrary.simpleMessage("刷新成功"),
        "webThankYouForYourPatronage":
            MessageLookupByLibrary.simpleMessage("谢谢惠顾"),
        "webWantBid": MessageLookupByLibrary.simpleMessage("求购出价"),
        "webYouHavRecharge": MessageLookupByLibrary.simpleMessage("您已充值"),
        "webYourFriendInviteCode": m31,
        "webYourTotalLotteryTimes": m32,
        "wechatPay": MessageLookupByLibrary.simpleMessage("微信支付"),
        "welcomeCs2goCookie": MessageLookupByLibrary.simpleMessage("欢迎访问"),
        "welcomeToCS2GO": MessageLookupByLibrary.simpleMessage("欢迎来到CS2GO"),
        "whatIs": MessageLookupByLibrary.simpleMessage("什么是"),
        "whycs2go": MessageLookupByLibrary.simpleMessage("为什么使用CS2GO？"),
        "withIn30Days": MessageLookupByLibrary.simpleMessage("30天内"),
        "withIn3Days": MessageLookupByLibrary.simpleMessage("3天内"),
        "withIn7Days": MessageLookupByLibrary.simpleMessage("7天内"),
        "withdrawAmount": MessageLookupByLibrary.simpleMessage("提现金额"),
        "withdrawIncomeAccount": MessageLookupByLibrary.simpleMessage("收款账号"),
        "withdrawLog": MessageLookupByLibrary.simpleMessage("提现记录"),
        "withdrawNote": MessageLookupByLibrary.simpleMessage("提现须知："),
        "withdrawNote1": m33,
        "withdrawNote2": m34,
        "withdrawNote3": MessageLookupByLibrary.simpleMessage("3.如需大额提现，请"),
        "withdrawNote4":
            MessageLookupByLibrary.simpleMessage("4.提现如遇到问题，请联系客服"),
        "wrongSteamAccountError":
            MessageLookupByLibrary.simpleMessage("Steam账号不符，请重新登录"),
        "yesterday": MessageLookupByLibrary.simpleMessage("昨日"),
        "youCancelOrder": MessageLookupByLibrary.simpleMessage("您已取消订单"),
        "youHaveBuyTradeOfferNeedsHandle": m35,
        "youHaveSellTradeOfferNeedsHandle": m36,
        "youShouldResponseInTimeAfterBuy": m37,
        "yourAccountBuyForbidden":
            MessageLookupByLibrary.simpleMessage("检测到您的账号已违规，已禁封购买功能，请稍后再试"),
        "yourAccountForbidden": m38,
        "yourInviteCode": m39,
        "yourInviteUrl": m40,
        "yourSteamHasNoGuard":
            MessageLookupByLibrary.simpleMessage("您的Steam账号没有令牌"),
        "yourSteamInventoryInvisiblePleaseOpenIt":
            MessageLookupByLibrary.simpleMessage(
                "检测到您的Steam库存没有公开，请先设置为公开（设置生效后存在延迟）"),
        "yourSteamUnableToTradePleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage("您的Steam无法交易，请稍后再试")
      };
}
