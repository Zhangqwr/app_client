// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(num) => "${num} 天前";

  static String m1(num) => "${num} 小时前";

  static String m2(num) => "${num} 分钟前";

  static String m3(num) => "${num} 年前";

  static String m4(time) => "您支付成功后，请5分钟内发送Steam报价，卖家将在${time}内发货en";

  static String m5(param1, param2) => "成功改价 ${param1} 件，失败 ${param2} 件en";

  static String m6(param1) => "确认下架选中的饰品吗？（共{ ${param1} }件）en";

  static String m7(name) => "language ${name}";

  static String m8(num) => "${num}求购";

  static String m9(param1, param2) => "总求购${param1}件，已完成${param2}件，是否终止订单en";

  static String m10(error) => "${error}";

  static String m11(name) => "Switch to ${name}";

  static String m12(length) => "请输入${length}位银行卡号";

  static String m13(object) => "请输入您的${object}";

  static String m14(num) => "总共成交${num}件饰品";

  static String m15(min, max) => "2.充值额度为 ${min}~${max}en";

  static String m16(days) => "已提交，预计${days}日内到账";

  static String m17(param1, param2) => "成功下架 ${param1} 件，失败 ${param2} 件en";

  static String m18(param1, param2) => "${param1} , s ${param2}";

  static String m19(param1, param2) => "成功上架 ${param1} 件，失败 ${param2} 件en";

  static String m20(time) => "1.卖家发起供应报价后，您（求购方）需要在${time}内接受报价，en";

  static String m21(code) => "磨损：${code}";

  static String m22(code) => "图案模板：${code}";

  static String m23(code) => "皮肤编号：${code}";

  static String m24(code) => "您朋友的邀请码：${code}";

  static String m25(number) => "您已累计获取 ${number} 次抽奖机会";

  static String m26(min, max, rate, min_fee) =>
      "1. Withdrawal limit ${min}~${max}, withdrawal rate ${rate}% minimum  ${min_fee}, rounded up;";

  static String m27(count, day) =>
      "2. The maximum number of withdrawals in a single day is ${count} times, and the account will be received within ${day} days after the withdrawal;";

  static String m28(time) => "买家购买后，需要您在${time}回应报价en";

  static String m29(account) =>
      "检测到您绑定的steam账号【${account}】暂不能交易。无法使用购买，上架，求购，供应功能en";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "Resend": MessageLookupByLibrary.simpleMessage("resend"),
        "abrasion": MessageLookupByLibrary.simpleMessage("磨损"),
        "accessoryWanting": MessageLookupByLibrary.simpleMessage("饰品正在求购en"),
        "accessoryWantingPleaseTerminalIt":
            MessageLookupByLibrary.simpleMessage(
                "饰品最多存在一个求购订单，请先终止后再发起新的求购订单。en"),
        "accountExceptionContactCustomerService":
            MessageLookupByLibrary.simpleMessage("账号异常，请联系客服en"),
        "accountForbidden": MessageLookupByLibrary.simpleMessage("账号封禁en"),
        "accountMsg": MessageLookupByLibrary.simpleMessage("账号信息en"),
        "accountViolationRemindMsg":
            MessageLookupByLibrary.simpleMessage("检测到您的账号已违规，已封禁供应功能，请稍后再试en"),
        "add": MessageLookupByLibrary.simpleMessage("添加"),
        "agoDays": m0,
        "agoHours": m1,
        "agoMinutes": m2,
        "agoYears": m3,
        "agreementTips": MessageLookupByLibrary.simpleMessage("登录或注册即表示您同意en"),
        "aliPay": MessageLookupByLibrary.simpleMessage("支付宝支付en"),
        "all": MessageLookupByLibrary.simpleMessage("全部en"),
        "allHadRead": MessageLookupByLibrary.simpleMessage("全部已读en"),
        "allSelect": MessageLookupByLibrary.simpleMessage("全选en"),
        "and": MessageLookupByLibrary.simpleMessage("and"),
        "anniversary": MessageLookupByLibrary.simpleMessage("anniversary"),
        "appName": MessageLookupByLibrary.simpleMessage("appName"),
        "appearance": MessageLookupByLibrary.simpleMessage("外观en"),
        "applePay": MessageLookupByLibrary.simpleMessage("Apple Pay"),
        "avatar": MessageLookupByLibrary.simpleMessage("头像en"),
        "award": MessageLookupByLibrary.simpleMessage("award"),
        "backToPreviousStep": MessageLookupByLibrary.simpleMessage("返回上一步en"),
        "balanceFrozen": MessageLookupByLibrary.simpleMessage("Frozen balance"),
        "balanceFrozenDesc":
            MessageLookupByLibrary.simpleMessage("求购或账号违规冻结的余额，包含可提现和不可提现余额"),
        "balanceNoWithdrawal":
            MessageLookupByLibrary.simpleMessage("Balance no withdraw"),
        "balanceNoWithdrawalDesc": MessageLookupByLibrary.simpleMessage(
            "该余额是通过充值获得，只能用于饰品购买，不可提现（进行余额支出时，优先使用此余额）"),
        "balanceNotEnough": MessageLookupByLibrary.simpleMessage("余额不足en"),
        "balancePay": MessageLookupByLibrary.simpleMessage("余额支付en"),
        "balanceWithdrawal": MessageLookupByLibrary.simpleMessage("Balance"),
        "balanceWithdrawalDesc":
            MessageLookupByLibrary.simpleMessage("该余额是通过售卖饰品道具获得，可提现"),
        "bankAgent": MessageLookupByLibrary.simpleMessage("bank agent"),
        "bankCard": MessageLookupByLibrary.simpleMessage("银行卡"),
        "bankCardNumber": MessageLookupByLibrary.simpleMessage("银行卡号"),
        "bankcardNumberError":
            MessageLookupByLibrary.simpleMessage("card number error"),
        "bindPhoneDescribe":
            MessageLookupByLibrary.simpleMessage("为了及时通知您发货，请验证手机号"),
        "bindPhoneDescribeDetailed": MessageLookupByLibrary.simpleMessage(
            "您的手机号仅用于接受交易信息，CS2GO不会通过手机号向您索要Steam账号或者其他信息"),
        "bindPhoneInputCodeDescribe":
            MessageLookupByLibrary.simpleMessage("请您输入短信验证码"),
        "bindPhoneNumber": MessageLookupByLibrary.simpleMessage("绑定手机号en"),
        "bindPhoneNumberError":
            MessageLookupByLibrary.simpleMessage("绑定手机号失败en"),
        "bindPhoneNumberSuc": MessageLookupByLibrary.simpleMessage("绑定手机号成功en"),
        "bindPhoneRemindMsg":
            MessageLookupByLibrary.simpleMessage("将用于通知您的账号和交易信息en"),
        "bindSteamApiKey":
            MessageLookupByLibrary.simpleMessage("绑定steam API KEYen"),
        "bindSteamHadProblemRemind": MessageLookupByLibrary.simpleMessage(
            "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈en"),
        "bindSteamTradeLink":
            MessageLookupByLibrary.simpleMessage("绑定steam 交易链接en"),
        "buyDqfPaymentNotice": MessageLookupByLibrary.simpleMessage(
            "您支付成功后，卖家12小时内发货，您需要在12小时内收货en"),
        "buyError": MessageLookupByLibrary.simpleMessage("购买失败en"),
        "buyForbidden": MessageLookupByLibrary.simpleMessage("购买禁封en"),
        "buyOrder": MessageLookupByLibrary.simpleMessage("购买订单en"),
        "buyOrderWaitPay": MessageLookupByLibrary.simpleMessage("购买待付款"),
        "buyOrderWaitPayDesc":
            MessageLookupByLibrary.simpleMessage("您当前有购买待付款的物品，请前往付款"),
        "buyPaymentNotice": m4,
        "buyPrice": MessageLookupByLibrary.simpleMessage("购买价格en"),
        "buySuc": MessageLookupByLibrary.simpleMessage("购买成功en"),
        "buyTips": MessageLookupByLibrary.simpleMessage("Buy tips"),
        "buyTips1":
            MessageLookupByLibrary.simpleMessage("1.您发起报价后，卖家将在12小时内回应报价。en"),
        "buyTips2": MessageLookupByLibrary.simpleMessage(
            "2.卖家恶意取消、修改、超时将受到系统惩罚，并原路退款。en"),
        "buyTips3": MessageLookupByLibrary.simpleMessage(
            "3.如需取消报价，请在付款30分钟后取消报价，否则将受到系统惩罚。en"),
        "buyTips4": MessageLookupByLibrary.simpleMessage(
            "*卖家回应报价后，您无需再确认收货，请不要接受卖家修改后的steam交易报价en"),
        "buyTips5":
            MessageLookupByLibrary.simpleMessage("1.购买成功后，卖家将在12小时内发起报价。en"),
        "buyTips6":
            MessageLookupByLibrary.simpleMessage("2.买家恶意取消，超时和修改报价，将受到系统惩罚。en"),
        "buyTips7": MessageLookupByLibrary.simpleMessage(
            "*卖家发起报价后，您需要在12小时内确认收货，请留意消息通知。en"),
        "buyer": MessageLookupByLibrary.simpleMessage("买家en"),
        "buyerAccountError": MessageLookupByLibrary.simpleMessage("买家账号异常en"),
        "buyerCancelTrade": MessageLookupByLibrary.simpleMessage("买家取消报价en"),
        "buyerJoinSteam": MessageLookupByLibrary.simpleMessage("买家加入Steam：en"),
        "buyerReceiveTimeout": MessageLookupByLibrary.simpleMessage("买家收货超时en"),
        "buyerSendOfferFailed":
            MessageLookupByLibrary.simpleMessage("买家发送报价失败en"),
        "buyerSendOfferTimeout":
            MessageLookupByLibrary.simpleMessage("买家报价超时en"),
        "canSeeInBuyList": MessageLookupByLibrary.simpleMessage("可前往购买订单查看。en"),
        "canSeeInSellList":
            MessageLookupByLibrary.simpleMessage("可前往出售订单查看。en"),
        "cancel": MessageLookupByLibrary.simpleMessage("取消en"),
        "carefullyOrnaments": MessageLookupByLibrary.simpleMessage("精选饰品en"),
        "carefullyOrnamentsTitle":
            MessageLookupByLibrary.simpleMessage("饰品筛选en"),
        "cashBalanceOutRange":
            MessageLookupByLibrary.simpleMessage("可提现余额不在范围内"),
        "changePriceResultNumberNotice": m5,
        "checkBuyerMsgAndWaitBuyerReceive":
            MessageLookupByLibrary.simpleMessage(
                "注意核对买家Steam信息，确认后，请等待买家接受报价en"),
        "clickToBuy": MessageLookupByLibrary.simpleMessage("点击购买"),
        "close": MessageLookupByLibrary.simpleMessage("关闭en"),
        "clothChapter": MessageLookupByLibrary.simpleMessage("布章en"),
        "codeVerification":
            MessageLookupByLibrary.simpleMessage("verification code"),
        "codeVerificationHadSend":
            MessageLookupByLibrary.simpleMessage("Verification code is sent"),
        "codeVerificationSendError": MessageLookupByLibrary.simpleMessage(
            "Fail to send verification code"),
        "commonBtnTitleBack": MessageLookupByLibrary.simpleMessage("返回en"),
        "commonBtnTitleBuy": MessageLookupByLibrary.simpleMessage("purchase"),
        "commonBtnTitleCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "commonBtnTitleChangePrice":
            MessageLookupByLibrary.simpleMessage("改价en"),
        "commonBtnTitleConfirm": MessageLookupByLibrary.simpleMessage("确定en"),
        "commonBtnTitleDealHistory":
            MessageLookupByLibrary.simpleMessage("成交历史en"),
        "commonBtnTitleHistoricalTrend":
            MessageLookupByLibrary.simpleMessage("历史走势en"),
        "commonBtnTitleReset": MessageLookupByLibrary.simpleMessage("重置en"),
        "commonBtnTitleSell": MessageLookupByLibrary.simpleMessage("Sell"),
        "commonBtnTitleSupply": MessageLookupByLibrary.simpleMessage("供应en"),
        "commonBtnTitleSure": MessageLookupByLibrary.simpleMessage("Confirm"),
        "commonBtnTitleTermination":
            MessageLookupByLibrary.simpleMessage("终止en"),
        "commonBtnTitleToMarket":
            MessageLookupByLibrary.simpleMessage("Go to the market"),
        "commonBtnTitleWant": MessageLookupByLibrary.simpleMessage("Purchase"),
        "complete": MessageLookupByLibrary.simpleMessage("完成"),
        "completeSetup": MessageLookupByLibrary.simpleMessage("完成设置en"),
        "confirmBinding": MessageLookupByLibrary.simpleMessage("确认绑定en"),
        "confirmChangePrice": MessageLookupByLibrary.simpleMessage("确认改价en"),
        "confirmDownTheShelvesSelectedGoods": m6,
        "confirmOffer": MessageLookupByLibrary.simpleMessage("确认报价en"),
        "confirmPhoneNumber": MessageLookupByLibrary.simpleMessage("确认手机号en"),
        "confirmProvide": MessageLookupByLibrary.simpleMessage("确认供应en"),
        "confirmTermination": MessageLookupByLibrary.simpleMessage("确认终止en"),
        "confirmToWithdraw":
            MessageLookupByLibrary.simpleMessage("Confirm withdraw"),
        "confirmToken": MessageLookupByLibrary.simpleMessage(
            "Please confirm your token now"),
        "confirmVertificationCode":
            MessageLookupByLibrary.simpleMessage("确认验证码en"),
        "confirmWant": MessageLookupByLibrary.simpleMessage("确认求购en"),
        "connectServerTimeout":
            MessageLookupByLibrary.simpleMessage("Connect to server timeout"),
        "contactCustomerService": MessageLookupByLibrary.simpleMessage("联系客服"),
        "continueLearning": MessageLookupByLibrary.simpleMessage("继续学习en"),
        "continueOnSell": MessageLookupByLibrary.simpleMessage("继续上架en"),
        "continuePay": MessageLookupByLibrary.simpleMessage("继续支付en"),
        "contractDamage":
            MessageLookupByLibrary.simpleMessage("contract damage"),
        "cookieClause": MessageLookupByLibrary.simpleMessage("cookie条款en"),
        "copy": MessageLookupByLibrary.simpleMessage("复制en"),
        "copyFail": MessageLookupByLibrary.simpleMessage("复制失败en"),
        "copySuc": MessageLookupByLibrary.simpleMessage("复制成功en"),
        "createWantResultToast":
            MessageLookupByLibrary.simpleMessage("创建求购成功en"),
        "csgoInventoryFullPleaseCleanFirst":
            MessageLookupByLibrary.simpleMessage(
                "steam csgo库存已达上限，请先清理库存后再进行购买。（清理后请前往饰品上架页面刷新库存）en"),
        "currencySymbol": MessageLookupByLibrary.simpleMessage("\$"),
        "currentHighest": MessageLookupByLibrary.simpleMessage("当前最高en"),
        "currentLanguage": m7,
        "currentSelling": MessageLookupByLibrary.simpleMessage("当前在售en"),
        "currentSellingNum": MessageLookupByLibrary.simpleMessage("件在售en"),
        "currentWanting": MessageLookupByLibrary.simpleMessage("当前求购en"),
        "currentWantingNum": m8,
        "custom": MessageLookupByLibrary.simpleMessage("自定义"),
        "dataNotFound": MessageLookupByLibrary.simpleMessage("数据不存在en"),
        "day": MessageLookupByLibrary.simpleMessage("天en"),
        "deSelling": MessageLookupByLibrary.simpleMessage("已下架en"),
        "deSellingFail": MessageLookupByLibrary.simpleMessage("下架失败en"),
        "decoding2D3D": MessageLookupByLibrary.simpleMessage("resolving"),
        "downTheShelves": MessageLookupByLibrary.simpleMessage("下架en"),
        "downTheShelvesConfirm": MessageLookupByLibrary.simpleMessage("下架确认en"),
        "dqfBuySuccessMessage": MessageLookupByLibrary.simpleMessage(
            "卖家将在 12 小时内发起报价，您需要在卖家发起报价后 12 小时内确认收货，请留意消息通知。en"),
        "endWantingToolTips": m9,
        "error": m10,
        "errorTipsVerificationCodePleaseInputAgain":
            MessageLookupByLibrary.simpleMessage("验证码错误，请重新输入"),
        "estimatePrice": MessageLookupByLibrary.simpleMessage("values"),
        "estimatedUnfreezingBalance":
            MessageLookupByLibrary.simpleMessage("预计解冻余额：en"),
        "estimatedWithdraw": MessageLookupByLibrary.simpleMessage("预计到账"),
        "expiresTime": MessageLookupByLibrary.simpleMessage("过期时间en"),
        "fail": MessageLookupByLibrary.simpleMessage("failed"),
        "failedPleaseTryOrNot":
            MessageLookupByLibrary.simpleMessage("操作失败，是否再次尝试"),
        "failedToGetPleaseTryAgain":
            MessageLookupByLibrary.simpleMessage("获取失败，请重试en"),
        "fillInfo": MessageLookupByLibrary.simpleMessage("Fill Now"),
        "filterSortAbrasionAscending":
            MessageLookupByLibrary.simpleMessage("highest float"),
        "filterSortAbrasionDescending":
            MessageLookupByLibrary.simpleMessage("lowest float"),
        "filterSortDefault":
            MessageLookupByLibrary.simpleMessage("default sort"),
        "filterSortLastedRelease":
            MessageLookupByLibrary.simpleMessage("latest"),
        "filterSortPriceAscending":
            MessageLookupByLibrary.simpleMessage("lowest price"),
        "filterSortPriceDescending":
            MessageLookupByLibrary.simpleMessage("highest price"),
        "flowDetails": MessageLookupByLibrary.simpleMessage("流水明细en"),
        "follow": MessageLookupByLibrary.simpleMessage("关注en"),
        "fromSteamRelease":
            MessageLookupByLibrary.simpleMessage("Sale from Steam"),
        "getApiKeyFail":
            MessageLookupByLibrary.simpleMessage("获取 API KEY 失败en"),
        "getApiKeyReasonTips": MessageLookupByLibrary.simpleMessage(
            "需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。en"),
        "getApiKeySuccess":
            MessageLookupByLibrary.simpleMessage("获取 API KEY 成功en"),
        "getCodeVerification":
            MessageLookupByLibrary.simpleMessage("send verification code"),
        "getSteamInfoRemindFirst": MessageLookupByLibrary.simpleMessage(
            "1.如果您未创建过 API KEY，点击获取前往设置（需开通Steam市场功能 充值5美元）en"),
        "getSteamInfoRemindHighlight": MessageLookupByLibrary.simpleMessage(
            "也请您注意请勿乱点击外站链接，防止API KEY被劫持en"),
        "getSteamInfoRemindSecond":
            MessageLookupByLibrary.simpleMessage("2.Steam账号需绑定令牌，并超过7天en"),
        "getTradeOfferLinkFail":
            MessageLookupByLibrary.simpleMessage("获取交易链接失败en"),
        "getTradeOfferLinkSuccess":
            MessageLookupByLibrary.simpleMessage("获取交易链接成功en"),
        "giveUp": MessageLookupByLibrary.simpleMessage("放弃"),
        "goLogin": MessageLookupByLibrary.simpleMessage("前往登录"),
        "goRecharge": MessageLookupByLibrary.simpleMessage("前往充值en"),
        "goSteam": MessageLookupByLibrary.simpleMessage("查看Steam市场"),
        "goToGet": MessageLookupByLibrary.simpleMessage("前往获取en"),
        "goToInventory": MessageLookupByLibrary.simpleMessage("前往库存"),
        "goToLook": MessageLookupByLibrary.simpleMessage("前往查看"),
        "goToPublic": MessageLookupByLibrary.simpleMessage("前往公开en"),
        "goToSet": MessageLookupByLibrary.simpleMessage("go to set"),
        "goodsCDing": MessageLookupByLibrary.simpleMessage("该物品冷却中en"),
        "goodsChangePrice": MessageLookupByLibrary.simpleMessage("饰品改价en"),
        "goodsDetail": MessageLookupByLibrary.simpleMessage("饰品详情en"),
        "goodsSelling": MessageLookupByLibrary.simpleMessage("该物品上架中en"),
        "goodsToTheShelves": MessageLookupByLibrary.simpleMessage("饰品上架en"),
        "goodsUnableToTrade":
            MessageLookupByLibrary.simpleMessage("此物品已无法交易en"),
        "goodsUnavailable": MessageLookupByLibrary.simpleMessage("该物品不可交易en"),
        "hadFollow": MessageLookupByLibrary.simpleMessage("已关注en"),
        "hadInvalid": MessageLookupByLibrary.simpleMessage("已失效en"),
        "hadWantingNoNewWanting": MessageLookupByLibrary.simpleMessage(
            "当前饰品求购有订单在进行中，无法终止。请在订单完成后再终止求购。en"),
        "help": MessageLookupByLibrary.simpleMessage("帮助"),
        "hintTextInputClassName":
            MessageLookupByLibrary.simpleMessage("Please type in class name"),
        "hintTextInputItemName":
            MessageLookupByLibrary.simpleMessage("Please type in item name"),
        "hintTextInputMaxPrice": MessageLookupByLibrary.simpleMessage("最高价en"),
        "hintTextInputMinPrice": MessageLookupByLibrary.simpleMessage("最低价en"),
        "hintTextInputPrice": MessageLookupByLibrary.simpleMessage("请输入价格en"),
        "hintTextInputTemplateNumber":
            MessageLookupByLibrary.simpleMessage("请输入模板编号0-1000en"),
        "hintsSearchAccessory":
            MessageLookupByLibrary.simpleMessage("请输入饰品名称en"),
        "hotRecommend": MessageLookupByLibrary.simpleMessage("热门推荐en"),
        "hotRecommendTitle": MessageLookupByLibrary.simpleMessage("发现好饰品en"),
        "hour": MessageLookupByLibrary.simpleMessage("hour"),
        "iSee": MessageLookupByLibrary.simpleMessage("我明白了en"),
        "ignore": MessageLookupByLibrary.simpleMessage("忽略"),
        "imageLoadingFailed": MessageLookupByLibrary.simpleMessage("图片加载失败..."),
        "immediatelyReceive": MessageLookupByLibrary.simpleMessage("立即收货en"),
        "immediatelySendOffer":
            MessageLookupByLibrary.simpleMessage("立即发送报价en"),
        "include": MessageLookupByLibrary.simpleMessage("包括en"),
        "includeNonWithdrawalBalance":
            MessageLookupByLibrary.simpleMessage("包含不可提现余额en"),
        "inputCodeVerification": MessageLookupByLibrary.simpleMessage(
            "Please type in verification code"),
        "inputPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please type in your phone number"),
        "invalidGoods": MessageLookupByLibrary.simpleMessage("无效饰品en"),
        "invalidWant": MessageLookupByLibrary.simpleMessage("无效求购en"),
        "inventoryDisclosureSteam":
            MessageLookupByLibrary.simpleMessage("Steam 库存公开"),
        "inventoryFull": MessageLookupByLibrary.simpleMessage("库存上限en"),
        "inventoryInvisible": MessageLookupByLibrary.simpleMessage("库存未公开en"),
        "inventoryNotDisclosedManualSetting":
            MessageLookupByLibrary.simpleMessage("库存未公开，请手动设置en"),
        "inviteCode": MessageLookupByLibrary.simpleMessage("邀请码"),
        "lackBuyerAndSellerTime":
            MessageLookupByLibrary.simpleMessage("缺少买卖方时间en"),
        "languageChangeDesc": m11,
        "languageChangeTitle":
            MessageLookupByLibrary.simpleMessage("Switch language"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("Chinese, Simplified"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("English"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("Thai"),
        "leftTimeToPay": MessageLookupByLibrary.simpleMessage("支付剩余时间"),
        "loadErrorClickRetry":
            MessageLookupByLibrary.simpleMessage("加载出错，点击重试"),
        "loadErrorTryAgainLater":
            MessageLookupByLibrary.simpleMessage("请求失败，请稍后重试en"),
        "loadingWaitMoment": MessageLookupByLibrary.simpleMessage("加载中，请稍后"),
        "logOut": MessageLookupByLibrary.simpleMessage("退出登录en"),
        "logOutError": MessageLookupByLibrary.simpleMessage("退出失败en"),
        "loginAtOnce": MessageLookupByLibrary.simpleMessage("立即登录"),
        "loginBySteam": MessageLookupByLibrary.simpleMessage("通过Steam登录en"),
        "loginFailureReminder": MessageLookupByLibrary.simpleMessage(
            "Session expired,please login again"),
        "loginLookMoreRemind":
            MessageLookupByLibrary.simpleMessage("登录CS2GO，可查看更多"),
        "loginOrRegister": MessageLookupByLibrary.simpleMessage("登录 / 注册en"),
        "lookHelps": MessageLookupByLibrary.simpleMessage("查看帮助en"),
        "lookOrder": MessageLookupByLibrary.simpleMessage("查看订单en"),
        "lookWant": MessageLookupByLibrary.simpleMessage("查看求购en"),
        "makeSteamInventoryVisible":
            MessageLookupByLibrary.simpleMessage("公开steam 库存en"),
        "marketItemNotExist": MessageLookupByLibrary.simpleMessage("饰品已售出"),
        "maxPrice": MessageLookupByLibrary.simpleMessage("最高价格en"),
        "maxWantPrice": MessageLookupByLibrary.simpleMessage("求购最高en"),
        "maxWithdraw": MessageLookupByLibrary.simpleMessage("最多可提现"),
        "minPrice": MessageLookupByLibrary.simpleMessage("最低价格en"),
        "minSellPrice": MessageLookupByLibrary.simpleMessage("最低售价en"),
        "mineMenuItemTitleBuyOrder":
            MessageLookupByLibrary.simpleMessage("Buy orders"),
        "mineMenuItemTitleCollectClass":
            MessageLookupByLibrary.simpleMessage("Followed class"),
        "mineMenuItemTitleCollectItem":
            MessageLookupByLibrary.simpleMessage("Followed item"),
        "mineMenuItemTitleHelpCenter":
            MessageLookupByLibrary.simpleMessage("Help center"),
        "mineMenuItemTitleMyWant":
            MessageLookupByLibrary.simpleMessage("My purchasing"),
        "mineMenuItemTitleSellingManage":
            MessageLookupByLibrary.simpleMessage("Selling items"),
        "mineMenuItemTitleSellingOrder":
            MessageLookupByLibrary.simpleMessage("Selling order"),
        "mineMenuItemTitleShopSet":
            MessageLookupByLibrary.simpleMessage("Shop settings"),
        "mineMenuItemTitleSteamSet":
            MessageLookupByLibrary.simpleMessage("Steam settings"),
        "mineMenuItemTitleWaitReceive":
            MessageLookupByLibrary.simpleMessage("Wait for receive"),
        "mineMenuItemTitleWaitSend":
            MessageLookupByLibrary.simpleMessage("Wait for sending"),
        "mineMenuItemTitleWallet":
            MessageLookupByLibrary.simpleMessage("Wallet"),
        "mineMenuSectionTitleMyBuy":
            MessageLookupByLibrary.simpleMessage("My purchase"),
        "mineMenuSectionTitleMySell":
            MessageLookupByLibrary.simpleMessage("My sales"),
        "modify": MessageLookupByLibrary.simpleMessage("change"),
        "modifyPriceConfirm": MessageLookupByLibrary.simpleMessage("改价确认en"),
        "modifyPriceFail": MessageLookupByLibrary.simpleMessage("改价失败en"),
        "monetaryUnit": MessageLookupByLibrary.simpleMessage("baht"),
        "more": MessageLookupByLibrary.simpleMessage("更多en"),
        "myInventory": MessageLookupByLibrary.simpleMessage("我的库存en"),
        "nameTags": MessageLookupByLibrary.simpleMessage("名称标签en"),
        "needBuyOrderHandle":
            MessageLookupByLibrary.simpleMessage("您购买的物品，需要处理报价"),
        "needGuardConfirmDesc":
            MessageLookupByLibrary.simpleMessage("您有交易等待令牌确认"),
        "needSellOrderHandle":
            MessageLookupByLibrary.simpleMessage("您出售的物品，需要处理报价"),
        "needVerify": MessageLookupByLibrary.simpleMessage("需要验证"),
        "needVerifyYourSteamAccount":
            MessageLookupByLibrary.simpleMessage("需要验证您绑定的Steam账号，请登录完成验证"),
        "networkError": MessageLookupByLibrary.simpleMessage("network error"),
        "nickName": MessageLookupByLibrary.simpleMessage("昵称en"),
        "noCollectClass":
            MessageLookupByLibrary.simpleMessage("No collected classes"),
        "noCollectItem":
            MessageLookupByLibrary.simpleMessage("No followed items"),
        "noData": MessageLookupByLibrary.simpleMessage("没有数据"),
        "noFeeInPromotionPeriod":
            MessageLookupByLibrary.simpleMessage("（活动期间，暂免手续费）"),
        "noneTransaction": MessageLookupByLibrary.simpleMessage("不可交易en"),
        "normalTransaction": MessageLookupByLibrary.simpleMessage("正常交易en"),
        "noticeSystem": MessageLookupByLibrary.simpleMessage("系统通知en"),
        "noticeTransaction": MessageLookupByLibrary.simpleMessage("交易通知en"),
        "number": MessageLookupByLibrary.simpleMessage("数量en"),
        "obtain": MessageLookupByLibrary.simpleMessage("获取en"),
        "offLine": MessageLookupByLibrary.simpleMessage("offline"),
        "onLine": MessageLookupByLibrary.simpleMessage("online"),
        "onSellFail": MessageLookupByLibrary.simpleMessage("上架失败en"),
        "onSelling": MessageLookupByLibrary.simpleMessage("已上架en"),
        "oneKeyFixPrice": MessageLookupByLibrary.simpleMessage("一键定价en"),
        "oneKeySet": MessageLookupByLibrary.simpleMessage("一键设置en"),
        "open": MessageLookupByLibrary.simpleMessage("open"),
        "openDate": MessageLookupByLibrary.simpleMessage("解封日期en"),
        "openInventoryVisibleFail":
            MessageLookupByLibrary.simpleMessage("设置库存公开失败en"),
        "openInventoryVisibleSuccess":
            MessageLookupByLibrary.simpleMessage("设置库存公开成功en"),
        "openShopAfterUpdate":
            MessageLookupByLibrary.simpleMessage("更新后再开启店铺。en"),
        "openShopNeeds": MessageLookupByLibrary.simpleMessage("开启店铺需要en"),
        "operation": MessageLookupByLibrary.simpleMessage("operation"),
        "operationFailPleaseRecharge":
            MessageLookupByLibrary.simpleMessage("操作失败，账号余额不足，请前往充值。en"),
        "orderBuyLog": MessageLookupByLibrary.simpleMessage("购买记录en"),
        "orderDetail": MessageLookupByLibrary.simpleMessage("订单详情en"),
        "orderNotExist": MessageLookupByLibrary.simpleMessage("订单不存在en"),
        "orderNumber": MessageLookupByLibrary.simpleMessage("订单编号en"),
        "orderTime": MessageLookupByLibrary.simpleMessage("订单时间en"),
        "orderType": MessageLookupByLibrary.simpleMessage("订单类型en"),
        "ordinary": MessageLookupByLibrary.simpleMessage("ordinary"),
        "ornamentsCatalogue": MessageLookupByLibrary.simpleMessage("饰品目录en"),
        "ornamentsTransaction": MessageLookupByLibrary.simpleMessage("饰品交易en"),
        "other": MessageLookupByLibrary.simpleMessage("其他en"),
        "otherPartyJoinSteamTime":
            MessageLookupByLibrary.simpleMessage("对方加入Steam日期：en"),
        "pageErrorRetryOrNot":
            MessageLookupByLibrary.simpleMessage("页面加载出错，是否重试？en"),
        "pageInitError": MessageLookupByLibrary.simpleMessage("页面初始化错误en"),
        "paintSeed": MessageLookupByLibrary.simpleMessage("图案模板"),
        "parsingOngoing": MessageLookupByLibrary.simpleMessage("解析中en"),
        "parsingToPrepare": MessageLookupByLibrary.simpleMessage("解析en"),
        "pay": MessageLookupByLibrary.simpleMessage("支付en"),
        "payFailedPleaseRetry":
            MessageLookupByLibrary.simpleMessage("支付失败，请重新操作en"),
        "paySolution": MessageLookupByLibrary.simpleMessage("Pay Solution"),
        "paySucSendOfferNotice": MessageLookupByLibrary.simpleMessage(
            "向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。en"),
        "payTimeout": MessageLookupByLibrary.simpleMessage("支付超时en"),
        "payType": MessageLookupByLibrary.simpleMessage("支付方式en"),
        "payment": MessageLookupByLibrary.simpleMessage("付款en"),
        "paymentSuccessful": MessageLookupByLibrary.simpleMessage("支付成功en"),
        "personName": MessageLookupByLibrary.simpleMessage("姓名"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("手机号en"),
        "piece": MessageLookupByLibrary.simpleMessage("piece"),
        "pieceNumber": MessageLookupByLibrary.simpleMessage("total count"),
        "placeholderErrorBtn": MessageLookupByLibrary.simpleMessage("Reload"),
        "placeholderErrorMsg":
            MessageLookupByLibrary.simpleMessage("No network, try refresh"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("Invalid data"),
        "placeholderNoDataMsg": MessageLookupByLibrary.simpleMessage("No data"),
        "placeholderNoNoticeMsg":
            MessageLookupByLibrary.simpleMessage("No notices"),
        "pleaseAdd": MessageLookupByLibrary.simpleMessage("请添加"),
        "pleaseBindOwnerBankCard":
            MessageLookupByLibrary.simpleMessage("请绑定持卡人本人的银行卡"),
        "pleaseCheckOrderStatus":
            MessageLookupByLibrary.simpleMessage("该订单无需操作，请确认状态"),
        "pleaseConfirmAllPrice":
            MessageLookupByLibrary.simpleMessage("请确认全部价格en"),
        "pleaseConfirmToken":
            MessageLookupByLibrary.simpleMessage("请前往Steam令牌确认"),
        "pleaseFillNextInfoBeforeSell":
            MessageLookupByLibrary.simpleMessage("上架饰品请先完善以下信息en"),
        "pleaseFillSteamBeforeOperation":
            MessageLookupByLibrary.simpleMessage("您在操作前请先完善Steam信息en"),
        "pleaseFillYourInfos": MessageLookupByLibrary.simpleMessage(
            "Please fill in your information"),
        "pleaseFindReasonInOrderList":
            MessageLookupByLibrary.simpleMessage("请前往购买记录查看订单失败原因，支付金额原路退回。en"),
        "pleaseFinishSetBeforeTransaction":
            MessageLookupByLibrary.simpleMessage("请在交易前完成以下设置en"),
        "pleaseGotoWalletCheck":
            MessageLookupByLibrary.simpleMessage("请前往「我的钱包」查看"),
        "pleaseInputBankCardNumberWithLength": m12,
        "pleaseInputPhoneNumber":
            MessageLookupByLibrary.simpleMessage("请输入手机号"),
        "pleaseInputRealCodeVerification": MessageLookupByLibrary.simpleMessage(
            "Please type in correct verification code"),
        "pleaseInputRealPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please type in correct phone number"),
        "pleaseInputVerificationCode":
            MessageLookupByLibrary.simpleMessage("请输入验证码"),
        "pleaseInputWithdrawAmount": MessageLookupByLibrary.simpleMessage(
            "please type in money to withdraw"),
        "pleaseInputYour": m13,
        "pleaseLogin": MessageLookupByLibrary.simpleMessage("please login"),
        "pleaseManualSettingAPIKey":
            MessageLookupByLibrary.simpleMessage("API KEY未设置，请手动设置en"),
        "pleaseOperationManual":
            MessageLookupByLibrary.simpleMessage("请手动设置en"),
        "pleaseReTryBuy": MessageLookupByLibrary.simpleMessage("请重新购买"),
        "pleaseRetry": MessageLookupByLibrary.simpleMessage("please retry"),
        "pleaseSelectBankAgent":
            MessageLookupByLibrary.simpleMessage("Please select bank agent"),
        "pleaseWaitForComing": MessageLookupByLibrary.simpleMessage("敬请期待"),
        "pleaseWaitOfferCheck":
            MessageLookupByLibrary.simpleMessage("报价状态核查中，请等待"),
        "preIncome": MessageLookupByLibrary.simpleMessage("预收益en"),
        "priceModified": MessageLookupByLibrary.simpleMessage("已改价en"),
        "privacyAgreement": MessageLookupByLibrary.simpleMessage("隐私协议en"),
        "processing": MessageLookupByLibrary.simpleMessage("processing"),
        "promptPayTip": MessageLookupByLibrary.simpleMessage(
            "(Please take a screenshot for paying. The validity period is 15 minutes.)"),
        "propertyDescription": MessageLookupByLibrary.simpleMessage("属性描述"),
        "published": MessageLookupByLibrary.simpleMessage("已公开en"),
        "purchaseDetails": MessageLookupByLibrary.simpleMessage("求购详情en"),
        "quickSellProcess": MessageLookupByLibrary.simpleMessage("快速出售流程en"),
        "quickSellProcessInfoFirst":
            MessageLookupByLibrary.simpleMessage("1.买家发布求购信息；en"),
        "quickSellProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4.买家回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。en"),
        "quickSellProcessInfoSecond":
            MessageLookupByLibrary.simpleMessage("2.CS2GO冻结买家求购价值同等余额；en"),
        "quickSellProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3.卖家在CS2GO APP内向买家发起Steam交易报价；en"),
        "quotationAssistant": MessageLookupByLibrary.simpleMessage("报价助手en"),
        "quotationAssistantRemindMsg":
            MessageLookupByLibrary.simpleMessage("发货和收货请核对对方Steam信息一致！！！en"),
        "realIncome": MessageLookupByLibrary.simpleMessage("实际收入en"),
        "recentOrderNumbers": m14,
        "recentOrders": MessageLookupByLibrary.simpleMessage("最近交易"),
        "recently": MessageLookupByLibrary.simpleMessage("最近en"),
        "recentlySevenDays": MessageLookupByLibrary.simpleMessage("最近7天"),
        "recentlySixtyDays": MessageLookupByLibrary.simpleMessage("最近60天"),
        "recentlyThirtyDays": MessageLookupByLibrary.simpleMessage("最近30天"),
        "rechargeLog": MessageLookupByLibrary.simpleMessage("Recharge history"),
        "rechargeNote": MessageLookupByLibrary.simpleMessage("充值须知en"),
        "rechargeNote1": MessageLookupByLibrary.simpleMessage(
            "1.充值余额为不可提现余额，只能用于饰品购买和求购，不可用于提现。en"),
        "rechargeNote2": m15,
        "rechargeNote3":
            MessageLookupByLibrary.simpleMessage("3.充值退款将收取充值金额的1%作为退款服务费。en"),
        "referencePrice": MessageLookupByLibrary.simpleMessage("参考价：en"),
        "refund": MessageLookupByLibrary.simpleMessage("refund"),
        "registrationTimeSteam":
            MessageLookupByLibrary.simpleMessage("Steam注册时间：en"),
        "releaseWantSuc": MessageLookupByLibrary.simpleMessage("发布求购成功en"),
        "replaceBindPhoneDescribe":
            MessageLookupByLibrary.simpleMessage("请验证您需要更换的手机号"),
        "requestCancelled":
            MessageLookupByLibrary.simpleMessage("Request cancelled"),
        "resendCode": MessageLookupByLibrary.simpleMessage("重新发送"),
        "responseOffer": MessageLookupByLibrary.simpleMessage("Response Offer"),
        "saveFailed": MessageLookupByLibrary.simpleMessage("保存失败"),
        "saveSuccess": MessageLookupByLibrary.simpleMessage("保存成功"),
        "searchHistory": MessageLookupByLibrary.simpleMessage("搜索历史en"),
        "selectDownTheShelvesGoods":
            MessageLookupByLibrary.simpleMessage("请选择需要下架的饰品en"),
        "selectGoodsToSell":
            MessageLookupByLibrary.simpleMessage("请选择需要上架的饰品en"),
        "selectNeedChangePriceGoods":
            MessageLookupByLibrary.simpleMessage("请选择需要改价的饰品en"),
        "selectSupplyGoods": MessageLookupByLibrary.simpleMessage("请选择供应的物品en"),
        "sellCountLimited": MessageLookupByLibrary.simpleMessage("已超过在售数量限制en"),
        "sellError": MessageLookupByLibrary.simpleMessage("出售失败en"),
        "sellOrder": MessageLookupByLibrary.simpleMessage("出售订单en"),
        "sellSuc": MessageLookupByLibrary.simpleMessage("出售成功en"),
        "seller": MessageLookupByLibrary.simpleMessage("卖家en"),
        "sellerAccountError": MessageLookupByLibrary.simpleMessage("卖家账号异常en"),
        "sellerCancelTrade": MessageLookupByLibrary.simpleMessage("卖家取消报价en"),
        "sellerJoinSteam": MessageLookupByLibrary.simpleMessage("卖家加入Steam：en"),
        "sellerMsg": MessageLookupByLibrary.simpleMessage("卖家信息en"),
        "sellerShipTimeout": MessageLookupByLibrary.simpleMessage("卖家发货超时en"),
        "selling": MessageLookupByLibrary.simpleMessage("On sale"),
        "sellingGoods": MessageLookupByLibrary.simpleMessage("售卖en"),
        "sellingThird": MessageLookupByLibrary.simpleMessage("在售en"),
        "sendError": MessageLookupByLibrary.simpleMessage("发货失败en"),
        "sendOffer": MessageLookupByLibrary.simpleMessage("发送报价en"),
        "sendOfferSuc": MessageLookupByLibrary.simpleMessage("报价发送成功en"),
        "sendOfferSucNotice":
            MessageLookupByLibrary.simpleMessage("请等待卖家回应报价，后续无需再确认。en"),
        "sendSucAndThirtyMinutesToConfirm":
            MessageLookupByLibrary.simpleMessage(
                "报价发送成功，需要您30分钟内前往steam令牌确认，否则取消您的供应权限。en"),
        "sendTradeFrequentlyPleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage("发送报价过于频繁或待处理报价过多，请稍后再试。en"),
        "sendTradeOffer":
            MessageLookupByLibrary.simpleMessage("sending trade offer"),
        "sendTradeOfferFailedRetryOrNot":
            MessageLookupByLibrary.simpleMessage("报价发送失败，是否重试？th"),
        "sendTradeOfferTimeout":
            MessageLookupByLibrary.simpleMessage("发起报价超时en"),
        "sendTradeSuccess": MessageLookupByLibrary.simpleMessage("发送报价成功en"),
        "sendingTrade": MessageLookupByLibrary.simpleMessage("发送报价中en"),
        "serverNoResponse":
            MessageLookupByLibrary.simpleMessage("Server no response"),
        "serviceCharge": MessageLookupByLibrary.simpleMessage("手续费en"),
        "serviceFee": MessageLookupByLibrary.simpleMessage("Service fee"),
        "setting": MessageLookupByLibrary.simpleMessage("设置en"),
        "settingAbout": MessageLookupByLibrary.simpleMessage("关于en"),
        "settingAccount": MessageLookupByLibrary.simpleMessage("账号设置en"),
        "settingLanguage": MessageLookupByLibrary.simpleMessage("语言en"),
        "settingPublic": MessageLookupByLibrary.simpleMessage("设置公开en"),
        "settingPush": MessageLookupByLibrary.simpleMessage("消息推送en"),
        "sevenSendSucRate": MessageLookupByLibrary.simpleMessage("7天发货成功率en"),
        "sevenSendTime": MessageLookupByLibrary.simpleMessage("7天平均发货时间en"),
        "shareActiveLink": MessageLookupByLibrary.simpleMessage("已复制网址到粘贴板en"),
        "shopForbidden": MessageLookupByLibrary.simpleMessage("店铺封禁en"),
        "shopForbiddenGoodsInvisibleAndCannotSell":
            MessageLookupByLibrary.simpleMessage("店铺已封禁，已上架物品不会进行展示，无法上架新物品en"),
        "shopOffLineShowMsg": MessageLookupByLibrary.simpleMessage(
            "Your on sale items and purchasing orders will unavailable when your store is offline,but items paid will not affected"),
        "shopOffline": MessageLookupByLibrary.simpleMessage("store offline"),
        "shopOfflineAreYouSureSell":
            MessageLookupByLibrary.simpleMessage("店铺已离线，上架物品不会进行展示，是否继续上架？en"),
        "showWithdrawLog":
            MessageLookupByLibrary.simpleMessage("Check withdraw history"),
        "skinNumber": MessageLookupByLibrary.simpleMessage("皮肤编号"),
        "skip": MessageLookupByLibrary.simpleMessage("跳过en"),
        "skipSteamSetting": MessageLookupByLibrary.simpleMessage("跳过Steam设置en"),
        "steamAccountError":
            MessageLookupByLibrary.simpleMessage("steam账号无法交易en"),
        "steamAccountNotMatch":
            MessageLookupByLibrary.simpleMessage("Steam账号不符，请重新验证 en"),
        "steamAccountNotTrade":
            MessageLookupByLibrary.simpleMessage("您的Steam账号无法交易"),
        "steamAccountNotTradeDesc":
            MessageLookupByLibrary.simpleMessage("您的Steam账号无法交易，点击查看详情"),
        "steamApiKeyError":
            MessageLookupByLibrary.simpleMessage("steam api key 失效en"),
        "steamApiKeyErrorDescribe": MessageLookupByLibrary.simpleMessage(
            "你的API KEY已失效，请及时更新 API KEY，避免交易失败"),
        "steamConfig": MessageLookupByLibrary.simpleMessage("设置 Steam en"),
        "steamCookieExpiredError": MessageLookupByLibrary.simpleMessage(
            "Please login your steam account."),
        "steamIncompleteInformation":
            MessageLookupByLibrary.simpleMessage("Steam信息不完善en"),
        "steamInfoNoPublic":
            MessageLookupByLibrary.simpleMessage("Steam 信息未公开"),
        "steamInfoNoPublicDescribe": MessageLookupByLibrary.simpleMessage(
            "你的Steam 信息未公开，请及时更新公开设置，避免交易失败"),
        "steamInventoryNotExists":
            MessageLookupByLibrary.simpleMessage("steam饰品不存在en"),
        "steamInventoryPrivate":
            MessageLookupByLibrary.simpleMessage("steam库存未公开en"),
        "steamMarket": MessageLookupByLibrary.simpleMessage("Steam 市场"),
        "steamPerfectInformation":
            MessageLookupByLibrary.simpleMessage("完善Steam信息en"),
        "steamRegisterTimeUnavailable":
            MessageLookupByLibrary.simpleMessage("无法获取Steam注册时间 en"),
        "steamTradeUrlError":
            MessageLookupByLibrary.simpleMessage("steam 交易链接失效en"),
        "steamTradeUrlErrorDescribe":
            MessageLookupByLibrary.simpleMessage("你的交易链接已失效，请及时更新交易链接，避免交易失败"),
        "steamUnableToTradeShowMsg":
            MessageLookupByLibrary.simpleMessage("Steam无法交易/未绑定令牌，无法开启店铺en"),
        "stickers": MessageLookupByLibrary.simpleMessage("印花en"),
        "stickersAbrasion": MessageLookupByLibrary.simpleMessage("印花磨损en"),
        "storeStatus": MessageLookupByLibrary.simpleMessage("store status"),
        "submitFailedPleaseRetryOrContactCS":
            MessageLookupByLibrary.simpleMessage(
                "Submit failed, please retry or contact customer service."),
        "submittedAndWillTransferredAfterDays": m16,
        "success": MessageLookupByLibrary.simpleMessage("succeed"),
        "successDownTheShelvesResultNumberNotice": m17,
        "supplyAndSendOffer": MessageLookupByLibrary.simpleMessage("供应，发起报价en"),
        "supplyError": MessageLookupByLibrary.simpleMessage("供应失败en"),
        "supplyOrder": MessageLookupByLibrary.simpleMessage("供应订单en"),
        "supplySuc": MessageLookupByLibrary.simpleMessage("供应成功en"),
        "supplyViolation": MessageLookupByLibrary.simpleMessage("供应封禁en"),
        "sureLogOut": MessageLookupByLibrary.simpleMessage("确定登出吗?en"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("组件en"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("Home"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("Market"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("Mine"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("Inventory"),
        "terminalWantFail": MessageLookupByLibrary.simpleMessage("终止求购失败en"),
        "terminationWant": MessageLookupByLibrary.simpleMessage("终止求购en"),
        "testTwoParameters": m18,
        "thirtySendSucRate": MessageLookupByLibrary.simpleMessage("30天发货成功率en"),
        "thirtySendTime": MessageLookupByLibrary.simpleMessage("30天平均发货时间en"),
        "timeUnitHour": MessageLookupByLibrary.simpleMessage("小时"),
        "timeUnitMinute": MessageLookupByLibrary.simpleMessage("分钟"),
        "timeUnitSecond": MessageLookupByLibrary.simpleMessage("秒"),
        "tips": MessageLookupByLibrary.simpleMessage("提示"),
        "tipsZeroBuyActivityGiveUp":
            MessageLookupByLibrary.simpleMessage("返回，视为您放弃本次“0元购”活动"),
        "toSellOrderLookFailReason":
            MessageLookupByLibrary.simpleMessage("请前往出售记录查看订单失败原因。en"),
        "toSteamConfirm": MessageLookupByLibrary.simpleMessage("前往Steam令牌确认en"),
        "toTheShelves": MessageLookupByLibrary.simpleMessage("上架en"),
        "toTheShelvesConfirm": MessageLookupByLibrary.simpleMessage("上架确认en"),
        "toTheShelvesResultNumberNotice": m19,
        "tooManyWithdraw": MessageLookupByLibrary.simpleMessage("当日提现次数已达上限"),
        "tooMuchBuyOrderPleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage("当前存在购买订单过多，请稍后再试。en"),
        "tooMuchOrderWaitingPay":
            MessageLookupByLibrary.simpleMessage("当前购买待支付订单过多，无法发起新的购买订单。en"),
        "tooMuchOrderWaitingSendTrade":
            MessageLookupByLibrary.simpleMessage("当前等待报价订单过多，无法发起新的购买订单。en"),
        "totalSell": MessageLookupByLibrary.simpleMessage("共售出en"),
        "totalToPay": MessageLookupByLibrary.simpleMessage("总支付"),
        "tradeAfterFillSteamInfoInMyPageContinue":
            MessageLookupByLibrary.simpleMessage(
                "完善Steam信息为交易的前提，可在「我的」页面下方继续设置en"),
        "tradeEnd": MessageLookupByLibrary.simpleMessage("交易结束en"),
        "tradeError": MessageLookupByLibrary.simpleMessage("交易异常en"),
        "tradeLinkApiKeyFail":
            MessageLookupByLibrary.simpleMessage("获取交易链接 / API KEy失败en"),
        "tradeLinkApiKeySuccess":
            MessageLookupByLibrary.simpleMessage("获取交易链接 / API KEy 成功en"),
        "tradeOfferWaitSend": MessageLookupByLibrary.simpleMessage("报价待发送"),
        "tradeOfferWaitSendDescribe":
            MessageLookupByLibrary.simpleMessage("当前有购买报价待发送，是否发起报价？"),
        "tradeSuc": MessageLookupByLibrary.simpleMessage("交易成功en"),
        "tradeUrlSteam": MessageLookupByLibrary.simpleMessage("Steam 交易链接en"),
        "transactionBasicProcess":
            MessageLookupByLibrary.simpleMessage("交易基本流程en"),
        "transactionProcessCS2GO":
            MessageLookupByLibrary.simpleMessage("CS2GO交易流程en"),
        "transactionProcessInfoFirst":
            MessageLookupByLibrary.simpleMessage("1.卖家从Steam库存上架；en"),
        "transactionProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4.卖价回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。en"),
        "transactionProcessInfoSecond":
            MessageLookupByLibrary.simpleMessage("2.买家付款到CS2GO；en"),
        "transactionProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3.买家在CS2GO App内给卖家发起Steam交易报价；en"),
        "transactionSuspendWait":
            MessageLookupByLibrary.simpleMessage("交易暂挂中，请耐心等待en"),
        "turnToConfirm": MessageLookupByLibrary.simpleMessage("前往令牌确认en"),
        "turnToSteamSend": MessageLookupByLibrary.simpleMessage("前往Steam发货en"),
        "unitPrice": MessageLookupByLibrary.simpleMessage("单价en"),
        "unknownError": MessageLookupByLibrary.simpleMessage("未知错误en"),
        "unknownOrderType": MessageLookupByLibrary.simpleMessage("未知订单类型en"),
        "unknownWay": MessageLookupByLibrary.simpleMessage("未知方式en"),
        "unpublished": MessageLookupByLibrary.simpleMessage("未公开en"),
        "updateNow": MessageLookupByLibrary.simpleMessage("立即更新"),
        "useNewBankCardToWithdraw": MessageLookupByLibrary.simpleMessage(
            "Use new bank card to withdraw"),
        "userAgreement": MessageLookupByLibrary.simpleMessage("用户协议en"),
        "versionUpdate": MessageLookupByLibrary.simpleMessage("版本更新"),
        "waitAMoment": MessageLookupByLibrary.simpleMessage("检视图请求已发起，请耐心等待en"),
        "waitBuyerOffer": MessageLookupByLibrary.simpleMessage("等待买家报价en"),
        "waitBuyerPay": MessageLookupByLibrary.simpleMessage("等待买家支付en"),
        "waitBuyerReceive": MessageLookupByLibrary.simpleMessage("等待买家收货en"),
        "waitOffer": MessageLookupByLibrary.simpleMessage("等待报价en"),
        "waitPay": MessageLookupByLibrary.simpleMessage("等待支付en"),
        "waitReceive": MessageLookupByLibrary.simpleMessage("等待收货en"),
        "waitSellerSend": MessageLookupByLibrary.simpleMessage("等待卖家发货en"),
        "waitSend": MessageLookupByLibrary.simpleMessage("等待发货en"),
        "waitYouConfirmOffer":
            MessageLookupByLibrary.simpleMessage("等待您确认报价en"),
        "waitYourOffer": MessageLookupByLibrary.simpleMessage("等待您报价en"),
        "waitYourReceive": MessageLookupByLibrary.simpleMessage("等待您收货en"),
        "waitYourSend": MessageLookupByLibrary.simpleMessage("等待您发货en"),
        "waitingBuyerResponseOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for the buyer to respond to the offer"),
        "waitingForPayCode": MessageLookupByLibrary.simpleMessage("等待获取付款码"),
        "waitingSellerOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for seller\'s offer en"),
        "waitingSellerResponseOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for the seller to respond to the offer"),
        "waitingToPay": MessageLookupByLibrary.simpleMessage("等待您支付"),
        "waitingYouConfirmToken": MessageLookupByLibrary.simpleMessage(
            "Waiting for you to confirm the token"),
        "waitingYouResponseOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for your response to the offer"),
        "walletOrderDetail": MessageLookupByLibrary.simpleMessage("Detail"),
        "walletOrderInputMoney":
            MessageLookupByLibrary.simpleMessage("Please input money"),
        "walletOrderLookRechargeList":
            MessageLookupByLibrary.simpleMessage("Check recharge orders"),
        "walletOrderRecharge": MessageLookupByLibrary.simpleMessage("Recharge"),
        "walletOrderWithdrawal":
            MessageLookupByLibrary.simpleMessage("Withdraw"),
        "wantError": MessageLookupByLibrary.simpleMessage("求购失败en"),
        "wantExpirePleaseReload":
            MessageLookupByLibrary.simpleMessage("求购信息已过期，请刷新页面en"),
        "wantFrozenAmount": MessageLookupByLibrary.simpleMessage("件饰品，冻结金额en"),
        "wantHadEndBalanceHadThaw":
            MessageLookupByLibrary.simpleMessage("求购已终止，余额已解冻en"),
        "wantInstructions": MessageLookupByLibrary.simpleMessage("求购须知en"),
        "wantLaunch": MessageLookupByLibrary.simpleMessage("发起求购en"),
        "wantNoticeFirst": m20,
        "wantNoticeFirstSuffix":
            MessageLookupByLibrary.simpleMessage("否则扣除2%求购金额给卖家作为补偿。en"),
        "wantNoticeSecond":
            MessageLookupByLibrary.simpleMessage("2.请不要修改和取消报价，将导致永久封禁求购功能。en"),
        "wantNoticeThird":
            MessageLookupByLibrary.simpleMessage("3.请合理使用求购功能，避免频繁发起和取消求购。en"),
        "wantNum": MessageLookupByLibrary.simpleMessage("求购数量en"),
        "wantOrder": MessageLookupByLibrary.simpleMessage("求购订单en"),
        "wantPrice": MessageLookupByLibrary.simpleMessage("求购价格en"),
        "wantRecords": MessageLookupByLibrary.simpleMessage("求购记录en"),
        "wantStopCompensateProvide":
            MessageLookupByLibrary.simpleMessage("已退款 - 补偿供应方2%en"),
        "wantSuc": MessageLookupByLibrary.simpleMessage("求购成功en"),
        "wantSupply": MessageLookupByLibrary.simpleMessage("求购供应en"),
        "wantToBuy": MessageLookupByLibrary.simpleMessage("我要求购en"),
        "wantTotalPrice": MessageLookupByLibrary.simpleMessage("求购总价en"),
        "wantUnitPrice": MessageLookupByLibrary.simpleMessage("求购单价en"),
        "wanting": MessageLookupByLibrary.simpleMessage("正在求购en"),
        "weaponMall": MessageLookupByLibrary.simpleMessage("饰品商城en"),
        "webAbrasion": m21,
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
        "webActivityLotteryRulesThird":
            MessageLookupByLibrary.simpleMessage("3.每邀请一个用户额外获得一次抽奖机会"),
        "webActivityRules": MessageLookupByLibrary.simpleMessage("活动规则"),
        "webAwardRecord": MessageLookupByLibrary.simpleMessage("中奖记录"),
        "webBannerShareIntroduceTitle":
            MessageLookupByLibrary.simpleMessage("CS2GO 新功能"),
        "webBind": MessageLookupByLibrary.simpleMessage("绑定"),
        "webCS2GOPlatform":
            MessageLookupByLibrary.simpleMessage("CS2GO Steam饰品交易平台 en"),
        "webCancelCollection": MessageLookupByLibrary.simpleMessage("取消收藏成功"),
        "webCancelFocus": MessageLookupByLibrary.simpleMessage("取消关注成功"),
        "webClose": MessageLookupByLibrary.simpleMessage("Close"),
        "webCollectionSuccess": MessageLookupByLibrary.simpleMessage("收藏成功"),
        "webComeBackTomorrowGetOnceTime":
            MessageLookupByLibrary.simpleMessage("明天再来吧，每日1次哟"),
        "webCongratulationsOnGetting":
            MessageLookupByLibrary.simpleMessage("恭喜您！获得武器名称"),
        "webCopy": MessageLookupByLibrary.simpleMessage("复制"),
        "webCopyFail": MessageLookupByLibrary.simpleMessage("复制失败"),
        "webCopySuccess": MessageLookupByLibrary.simpleMessage("复制成功"),
        "webDownloadApp": MessageLookupByLibrary.simpleMessage("扫码下载"),
        "webDownloadLotteryPrizeAtNow":
            MessageLookupByLibrary.simpleMessage("下载CS2GO，立刻抽取免费奖品"),
        "webDownloadNow": MessageLookupByLibrary.simpleMessage("立即下载"),
        "webFasterCheaperSafer":
            MessageLookupByLibrary.simpleMessage("更快、更便宜、更安全en"),
        "webFinishedText": MessageLookupByLibrary.simpleMessage("没有更多数据了"),
        "webFocusSuccess": MessageLookupByLibrary.simpleMessage("关注成功"),
        "webGetItByCumulativeRechargeTen":
            MessageLookupByLibrary.simpleMessage("累计充值＞฿10 即可领取"),
        "webGetItByShare": MessageLookupByLibrary.simpleMessage("分享领取"),
        "webGetItNow": MessageLookupByLibrary.simpleMessage("立即领取"),
        "webGoNow": MessageLookupByLibrary.simpleMessage("立即前往"),
        "webGoRecharge": MessageLookupByLibrary.simpleMessage("前往充值"),
        "webGoodLuck": MessageLookupByLibrary.simpleMessage("运气真好！"),
        "webHadReceive": MessageLookupByLibrary.simpleMessage("已领取"),
        "webHadSelect": MessageLookupByLibrary.simpleMessage("已选择"),
        "webInputInviteCodeGetOneTime":
            MessageLookupByLibrary.simpleMessage("填写邀请码 您和您的朋友各获得一次邀请机会"),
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
        "webOk": MessageLookupByLibrary.simpleMessage("OK"),
        "webPaintSeed": m22,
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
        "webSelect": MessageLookupByLibrary.simpleMessage("选择"),
        "webSelectOneFromThree": MessageLookupByLibrary.simpleMessage("三选一"),
        "webSellOnCS2GOMinimumHandlingCharge":
            MessageLookupByLibrary.simpleMessage("卖CSGO皮肤就上CS2GO，手续费全世界最低"),
        "webSendOfferPayAttentionToCheck":
            MessageLookupByLibrary.simpleMessage("正在发送报价，请您注意查收"),
        "webSendWelfare": MessageLookupByLibrary.simpleMessage("福利大放送!!"),
        "webShareGoodNewsToFriend":
            MessageLookupByLibrary.simpleMessage("快把这个好消息分享给朋友吧"),
        "webSkinNumber": m23,
        "webSteamMsgDefect": MessageLookupByLibrary.simpleMessage("Steam信息不完整"),
        "webSteamMsgDefectUnableToCollect":
            MessageLookupByLibrary.simpleMessage("您的Steam信息不完整，无法领取，请前往补全"),
        "webSuccessText": MessageLookupByLibrary.simpleMessage("刷新成功"),
        "webThankYouForYourPatronage":
            MessageLookupByLibrary.simpleMessage("谢谢惠顾"),
        "webYouHavRecharge": MessageLookupByLibrary.simpleMessage("您已充值"),
        "webYourFriendInviteCode": m24,
        "webYourTotalLotteryTimes": m25,
        "wechatPay": MessageLookupByLibrary.simpleMessage("微信支付en"),
        "whatIs": MessageLookupByLibrary.simpleMessage("what is"),
        "withdrawAmount":
            MessageLookupByLibrary.simpleMessage("money to withdraw"),
        "withdrawIncomeAccount":
            MessageLookupByLibrary.simpleMessage("account to receive"),
        "withdrawLog": MessageLookupByLibrary.simpleMessage("Withdraw history"),
        "withdrawNote": MessageLookupByLibrary.simpleMessage("Withdraw notice"),
        "withdrawNote1": m26,
        "withdrawNote2": m27,
        "withdrawNote3": MessageLookupByLibrary.simpleMessage(
            "3. For large withdrawals, please"),
        "wrongSteamAccountError": MessageLookupByLibrary.simpleMessage(
            "Wrong Steam account, Please login again."),
        "youShouldResponseInTimeAfterBuy": m28,
        "yourAccountBuyForbidden":
            MessageLookupByLibrary.simpleMessage("检测到您的账号已违规，已禁封购买功能，请稍后再试en"),
        "yourAccountForbidden": m29,
        "yourSteamInventoryInvisiblePleaseOpenIt":
            MessageLookupByLibrary.simpleMessage(
                "检测到您的steam库存没有公开，请先设置为公开（设置生效后存在延迟）en")
      };
}
