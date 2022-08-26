// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `appName`
  String get appName {
    return Intl.message(
      'appName',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `language {name}`
  String currentLanguage(Object name) {
    return Intl.message(
      'language $name',
      name: 'currentLanguage',
      desc: '',
      args: [name],
    );
  }

  /// `{param1} , s {param2}`
  String testTwoParameters(Object param1, Object param2) {
    return Intl.message(
      '$param1 , s $param2',
      name: 'testTwoParameters',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `{error}`
  String error(Object error) {
    return Intl.message(
      '$error',
      name: 'error',
      desc: '',
      args: [error],
    );
  }

  /// `operation`
  String get operation {
    return Intl.message(
      'operation',
      name: 'operation',
      desc: '',
      args: [],
    );
  }

  /// `sending trade offer`
  String get sendTradeOffer {
    return Intl.message(
      'sending trade offer',
      name: 'sendTradeOffer',
      desc: '',
      args: [],
    );
  }

  /// `please retry`
  String get pleaseRetry {
    return Intl.message(
      'please retry',
      name: 'pleaseRetry',
      desc: '',
      args: [],
    );
  }

  /// `please login`
  String get pleaseLogin {
    return Intl.message(
      'please login',
      name: 'pleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `Wrong Steam account, Please login again.`
  String get wrongSteamAccountError {
    return Intl.message(
      'Wrong Steam account, Please login again.',
      name: 'wrongSteamAccountError',
      desc: '',
      args: [],
    );
  }

  /// `Please login your steam account.`
  String get steamCookieExpiredError {
    return Intl.message(
      'Please login your steam account.',
      name: 'steamCookieExpiredError',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get tabBarItemHome {
    return Intl.message(
      'Home',
      name: 'tabBarItemHome',
      desc: '',
      args: [],
    );
  }

  /// `Market`
  String get tabBarItemMarket {
    return Intl.message(
      'Market',
      name: 'tabBarItemMarket',
      desc: '',
      args: [],
    );
  }

  /// `Inventory`
  String get tabBarItemStock {
    return Intl.message(
      'Inventory',
      name: 'tabBarItemStock',
      desc: '',
      args: [],
    );
  }

  /// `Mine`
  String get tabBarItemMine {
    return Intl.message(
      'Mine',
      name: 'tabBarItemMine',
      desc: '',
      args: [],
    );
  }

  /// `组件en`
  String get tabBarItemDemo {
    return Intl.message(
      '组件en',
      name: 'tabBarItemDemo',
      desc: '',
      args: [],
    );
  }

  /// `Reload`
  String get placeholderErrorBtn {
    return Intl.message(
      'Reload',
      name: 'placeholderErrorBtn',
      desc: '',
      args: [],
    );
  }

  /// `No network, try refresh`
  String get placeholderErrorMsg {
    return Intl.message(
      'No network, try refresh',
      name: 'placeholderErrorMsg',
      desc: '',
      args: [],
    );
  }

  /// `No data`
  String get placeholderNoDataMsg {
    return Intl.message(
      'No data',
      name: 'placeholderNoDataMsg',
      desc: '',
      args: [],
    );
  }

  /// `No notices`
  String get placeholderNoNoticeMsg {
    return Intl.message(
      'No notices',
      name: 'placeholderNoNoticeMsg',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data`
  String get placeholderInvalidDataMsg {
    return Intl.message(
      'Invalid data',
      name: 'placeholderInvalidDataMsg',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageCurrent {
    return Intl.message(
      'English',
      name: 'languageCurrent',
      desc: '',
      args: [],
    );
  }

  /// `简体中文`
  String get languageChineseSimplified {
    return Intl.message(
      '简体中文',
      name: 'languageChineseSimplified',
      desc: '',
      args: [],
    );
  }

  /// `Chinese, Simplified`
  String get languageChineseSimplifiedDesc {
    return Intl.message(
      'Chinese, Simplified',
      name: 'languageChineseSimplifiedDesc',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageEnglish {
    return Intl.message(
      'English',
      name: 'languageEnglish',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageEnglishDesc {
    return Intl.message(
      'English',
      name: 'languageEnglishDesc',
      desc: '',
      args: [],
    );
  }

  /// `ภาษาไทย`
  String get languageThai {
    return Intl.message(
      'ภาษาไทย',
      name: 'languageThai',
      desc: '',
      args: [],
    );
  }

  /// `Thai`
  String get languageThaiDesc {
    return Intl.message(
      'Thai',
      name: 'languageThaiDesc',
      desc: '',
      args: [],
    );
  }

  /// `Switch language`
  String get languageChangeTitle {
    return Intl.message(
      'Switch language',
      name: 'languageChangeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Switch to {name}`
  String languageChangeDesc(Object name) {
    return Intl.message(
      'Switch to $name',
      name: 'languageChangeDesc',
      desc: '',
      args: [name],
    );
  }

  /// `My purchase`
  String get mineMenuSectionTitleMyBuy {
    return Intl.message(
      'My purchase',
      name: 'mineMenuSectionTitleMyBuy',
      desc: '',
      args: [],
    );
  }

  /// `My sales`
  String get mineMenuSectionTitleMySell {
    return Intl.message(
      'My sales',
      name: 'mineMenuSectionTitleMySell',
      desc: '',
      args: [],
    );
  }

  /// `Wallet`
  String get mineMenuItemTitleWallet {
    return Intl.message(
      'Wallet',
      name: 'mineMenuItemTitleWallet',
      desc: '',
      args: [],
    );
  }

  /// `Followed item`
  String get mineMenuItemTitleCollectItem {
    return Intl.message(
      'Followed item',
      name: 'mineMenuItemTitleCollectItem',
      desc: '',
      args: [],
    );
  }

  /// `Followed class`
  String get mineMenuItemTitleCollectClass {
    return Intl.message(
      'Followed class',
      name: 'mineMenuItemTitleCollectClass',
      desc: '',
      args: [],
    );
  }

  /// `Buy orders`
  String get mineMenuItemTitleBuyOrder {
    return Intl.message(
      'Buy orders',
      name: 'mineMenuItemTitleBuyOrder',
      desc: '',
      args: [],
    );
  }

  /// `My purchasing`
  String get mineMenuItemTitleMyWant {
    return Intl.message(
      'My purchasing',
      name: 'mineMenuItemTitleMyWant',
      desc: '',
      args: [],
    );
  }

  /// `Wait for receive`
  String get mineMenuItemTitleWaitReceive {
    return Intl.message(
      'Wait for receive',
      name: 'mineMenuItemTitleWaitReceive',
      desc: '',
      args: [],
    );
  }

  /// `Selling order`
  String get mineMenuItemTitleSellingOrder {
    return Intl.message(
      'Selling order',
      name: 'mineMenuItemTitleSellingOrder',
      desc: '',
      args: [],
    );
  }

  /// `Selling items`
  String get mineMenuItemTitleSellingManage {
    return Intl.message(
      'Selling items',
      name: 'mineMenuItemTitleSellingManage',
      desc: '',
      args: [],
    );
  }

  /// `Wait for sending`
  String get mineMenuItemTitleWaitSend {
    return Intl.message(
      'Wait for sending',
      name: 'mineMenuItemTitleWaitSend',
      desc: '',
      args: [],
    );
  }

  /// `Steam settings`
  String get mineMenuItemTitleSteamSet {
    return Intl.message(
      'Steam settings',
      name: 'mineMenuItemTitleSteamSet',
      desc: '',
      args: [],
    );
  }

  /// `Shop settings`
  String get mineMenuItemTitleShopSet {
    return Intl.message(
      'Shop settings',
      name: 'mineMenuItemTitleShopSet',
      desc: '',
      args: [],
    );
  }

  /// `Help center`
  String get mineMenuItemTitleHelpCenter {
    return Intl.message(
      'Help center',
      name: 'mineMenuItemTitleHelpCenter',
      desc: '',
      args: [],
    );
  }

  /// `Detail`
  String get walletOrderDetail {
    return Intl.message(
      'Detail',
      name: 'walletOrderDetail',
      desc: '',
      args: [],
    );
  }

  /// `Recharge`
  String get walletOrderRecharge {
    return Intl.message(
      'Recharge',
      name: 'walletOrderRecharge',
      desc: '',
      args: [],
    );
  }

  /// `Check recharge orders`
  String get walletOrderLookRechargeList {
    return Intl.message(
      'Check recharge orders',
      name: 'walletOrderLookRechargeList',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get walletOrderWithdrawal {
    return Intl.message(
      'Withdraw',
      name: 'walletOrderWithdrawal',
      desc: '',
      args: [],
    );
  }

  /// `Please input money`
  String get walletOrderInputMoney {
    return Intl.message(
      'Please input money',
      name: 'walletOrderInputMoney',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get commonBtnTitleSure {
    return Intl.message(
      'Confirm',
      name: 'commonBtnTitleSure',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get commonBtnTitleCancel {
    return Intl.message(
      'Cancel',
      name: 'commonBtnTitleCancel',
      desc: '',
      args: [],
    );
  }

  /// `purchase`
  String get commonBtnTitleBuy {
    return Intl.message(
      'purchase',
      name: 'commonBtnTitleBuy',
      desc: '',
      args: [],
    );
  }

  /// `Go to the market`
  String get commonBtnTitleToMarket {
    return Intl.message(
      'Go to the market',
      name: 'commonBtnTitleToMarket',
      desc: '',
      args: [],
    );
  }

  /// `Sell`
  String get commonBtnTitleSell {
    return Intl.message(
      'Sell',
      name: 'commonBtnTitleSell',
      desc: '',
      args: [],
    );
  }

  /// `Purchase`
  String get commonBtnTitleWant {
    return Intl.message(
      'Purchase',
      name: 'commonBtnTitleWant',
      desc: '',
      args: [],
    );
  }

  /// `No followed items`
  String get noCollectItem {
    return Intl.message(
      'No followed items',
      name: 'noCollectItem',
      desc: '',
      args: [],
    );
  }

  /// `No collected classes`
  String get noCollectClass {
    return Intl.message(
      'No collected classes',
      name: 'noCollectClass',
      desc: '',
      args: [],
    );
  }

  /// `Please type in class name`
  String get hintTextInputClassName {
    return Intl.message(
      'Please type in class name',
      name: 'hintTextInputClassName',
      desc: '',
      args: [],
    );
  }

  /// `Please type in item name`
  String get hintTextInputItemName {
    return Intl.message(
      'Please type in item name',
      name: 'hintTextInputItemName',
      desc: '',
      args: [],
    );
  }

  /// `件在售en`
  String get currentSellingNum {
    return Intl.message(
      '件在售en',
      name: 'currentSellingNum',
      desc: '',
      args: [],
    );
  }

  /// `设置en`
  String get setting {
    return Intl.message(
      '设置en',
      name: 'setting',
      desc: '',
      args: [],
    );
  }

  /// `账号设置en`
  String get settingAccount {
    return Intl.message(
      '账号设置en',
      name: 'settingAccount',
      desc: '',
      args: [],
    );
  }

  /// `语言en`
  String get settingLanguage {
    return Intl.message(
      '语言en',
      name: 'settingLanguage',
      desc: '',
      args: [],
    );
  }

  /// `消息推送en`
  String get settingPush {
    return Intl.message(
      '消息推送en',
      name: 'settingPush',
      desc: '',
      args: [],
    );
  }

  /// `关于en`
  String get settingAbout {
    return Intl.message(
      '关于en',
      name: 'settingAbout',
      desc: '',
      args: [],
    );
  }

  /// `退出登录en`
  String get logOut {
    return Intl.message(
      '退出登录en',
      name: 'logOut',
      desc: '',
      args: [],
    );
  }

  /// `确定登出吗?en`
  String get sureLogOut {
    return Intl.message(
      '确定登出吗?en',
      name: 'sureLogOut',
      desc: '',
      args: [],
    );
  }

  /// `退出失败en`
  String get logOutError {
    return Intl.message(
      '退出失败en',
      name: 'logOutError',
      desc: '',
      args: [],
    );
  }

  /// `头像en`
  String get avatar {
    return Intl.message(
      '头像en',
      name: 'avatar',
      desc: '',
      args: [],
    );
  }

  /// `昵称en`
  String get nickName {
    return Intl.message(
      '昵称en',
      name: 'nickName',
      desc: '',
      args: [],
    );
  }

  /// `手机号en`
  String get phoneNumber {
    return Intl.message(
      '手机号en',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `绑定手机号en`
  String get bindPhoneNumber {
    return Intl.message(
      '绑定手机号en',
      name: 'bindPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `绑定手机号成功en`
  String get bindPhoneNumberSuc {
    return Intl.message(
      '绑定手机号成功en',
      name: 'bindPhoneNumberSuc',
      desc: '',
      args: [],
    );
  }

  /// `绑定手机号失败en`
  String get bindPhoneNumberError {
    return Intl.message(
      '绑定手机号失败en',
      name: 'bindPhoneNumberError',
      desc: '',
      args: [],
    );
  }

  /// `交易通知en`
  String get noticeTransaction {
    return Intl.message(
      '交易通知en',
      name: 'noticeTransaction',
      desc: '',
      args: [],
    );
  }

  /// `系统通知en`
  String get noticeSystem {
    return Intl.message(
      '系统通知en',
      name: 'noticeSystem',
      desc: '',
      args: [],
    );
  }

  /// `全部已读en`
  String get allHadRead {
    return Intl.message(
      '全部已读en',
      name: 'allHadRead',
      desc: '',
      args: [],
    );
  }

  /// `关注en`
  String get follow {
    return Intl.message(
      '关注en',
      name: 'follow',
      desc: '',
      args: [],
    );
  }

  /// `已关注en`
  String get hadFollow {
    return Intl.message(
      '已关注en',
      name: 'hadFollow',
      desc: '',
      args: [],
    );
  }

  /// `卖家信息en`
  String get sellerMsg {
    return Intl.message(
      '卖家信息en',
      name: 'sellerMsg',
      desc: '',
      args: [],
    );
  }

  /// `外观en`
  String get appearance {
    return Intl.message(
      '外观en',
      name: 'appearance',
      desc: '',
      args: [],
    );
  }

  /// `图案模板：{code}`
  String webPaintSeed(Object code) {
    return Intl.message(
      '图案模板：$code',
      name: 'webPaintSeed',
      desc: '',
      args: [code],
    );
  }

  /// `皮肤编号：{code}`
  String webSkinNumber(Object code) {
    return Intl.message(
      '皮肤编号：$code',
      name: 'webSkinNumber',
      desc: '',
      args: [code],
    );
  }

  /// `印花en`
  String get stickers {
    return Intl.message(
      '印花en',
      name: 'stickers',
      desc: '',
      args: [],
    );
  }

  /// `印花磨损en`
  String get stickersAbrasion {
    return Intl.message(
      '印花磨损en',
      name: 'stickersAbrasion',
      desc: '',
      args: [],
    );
  }

  /// `piece`
  String get piece {
    return Intl.message(
      'piece',
      name: 'piece',
      desc: '',
      args: [],
    );
  }

  /// `共售出en`
  String get totalSell {
    return Intl.message(
      '共售出en',
      name: 'totalSell',
      desc: '',
      args: [],
    );
  }

  /// `7天发货成功率en`
  String get sevenSendSucRate {
    return Intl.message(
      '7天发货成功率en',
      name: 'sevenSendSucRate',
      desc: '',
      args: [],
    );
  }

  /// `7天平均发货时间en`
  String get sevenSendTime {
    return Intl.message(
      '7天平均发货时间en',
      name: 'sevenSendTime',
      desc: '',
      args: [],
    );
  }

  /// `30天发货成功率en`
  String get thirtySendSucRate {
    return Intl.message(
      '30天发货成功率en',
      name: 'thirtySendSucRate',
      desc: '',
      args: [],
    );
  }

  /// `30天平均发货时间en`
  String get thirtySendTime {
    return Intl.message(
      '30天平均发货时间en',
      name: 'thirtySendTime',
      desc: '',
      args: [],
    );
  }

  /// `请求失败，请稍后重试en`
  String get loadErrorTryAgainLater {
    return Intl.message(
      '请求失败，请稍后重试en',
      name: 'loadErrorTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `名称标签en`
  String get nameTags {
    return Intl.message(
      '名称标签en',
      name: 'nameTags',
      desc: '',
      args: [],
    );
  }

  /// `饰品详情en`
  String get goodsDetail {
    return Intl.message(
      '饰品详情en',
      name: 'goodsDetail',
      desc: '',
      args: [],
    );
  }

  /// `无效饰品en`
  String get invalidGoods {
    return Intl.message(
      '无效饰品en',
      name: 'invalidGoods',
      desc: '',
      args: [],
    );
  }

  /// `购买记录en`
  String get orderBuyLog {
    return Intl.message(
      '购买记录en',
      name: 'orderBuyLog',
      desc: '',
      args: [],
    );
  }

  /// `请输入饰品名称en`
  String get hintsSearchAccessory {
    return Intl.message(
      '请输入饰品名称en',
      name: 'hintsSearchAccessory',
      desc: '',
      args: [],
    );
  }

  /// `全部en`
  String get all {
    return Intl.message(
      '全部en',
      name: 'all',
      desc: '',
      args: [],
    );
  }

  /// `购买成功en`
  String get buySuc {
    return Intl.message(
      '购买成功en',
      name: 'buySuc',
      desc: '',
      args: [],
    );
  }

  /// `购买失败en`
  String get buyError {
    return Intl.message(
      '购买失败en',
      name: 'buyError',
      desc: '',
      args: [],
    );
  }

  /// `出售成功en`
  String get sellSuc {
    return Intl.message(
      '出售成功en',
      name: 'sellSuc',
      desc: '',
      args: [],
    );
  }

  /// `出售失败en`
  String get sellError {
    return Intl.message(
      '出售失败en',
      name: 'sellError',
      desc: '',
      args: [],
    );
  }

  /// `求购成功en`
  String get wantSuc {
    return Intl.message(
      '求购成功en',
      name: 'wantSuc',
      desc: '',
      args: [],
    );
  }

  /// `求购失败en`
  String get wantError {
    return Intl.message(
      '求购失败en',
      name: 'wantError',
      desc: '',
      args: [],
    );
  }

  /// `供应成功en`
  String get supplySuc {
    return Intl.message(
      '供应成功en',
      name: 'supplySuc',
      desc: '',
      args: [],
    );
  }

  /// `供应失败en`
  String get supplyError {
    return Intl.message(
      '供应失败en',
      name: 'supplyError',
      desc: '',
      args: [],
    );
  }

  /// `等待支付en`
  String get waitPay {
    return Intl.message(
      '等待支付en',
      name: 'waitPay',
      desc: '',
      args: [],
    );
  }

  /// `等待报价en`
  String get waitOffer {
    return Intl.message(
      '等待报价en',
      name: 'waitOffer',
      desc: '',
      args: [],
    );
  }

  /// `等待发货en`
  String get waitSend {
    return Intl.message(
      '等待发货en',
      name: 'waitSend',
      desc: '',
      args: [],
    );
  }

  /// `等待收货en`
  String get waitReceive {
    return Intl.message(
      '等待收货en',
      name: 'waitReceive',
      desc: '',
      args: [],
    );
  }

  /// `等待卖家发货en`
  String get waitSellerSend {
    return Intl.message(
      '等待卖家发货en',
      name: 'waitSellerSend',
      desc: '',
      args: [],
    );
  }

  /// `交易暂挂中，请耐心等待en`
  String get transactionSuspendWait {
    return Intl.message(
      '交易暂挂中，请耐心等待en',
      name: 'transactionSuspendWait',
      desc: '',
      args: [],
    );
  }

  /// `购买订单en`
  String get buyOrder {
    return Intl.message(
      '购买订单en',
      name: 'buyOrder',
      desc: '',
      args: [],
    );
  }

  /// `出售订单en`
  String get sellOrder {
    return Intl.message(
      '出售订单en',
      name: 'sellOrder',
      desc: '',
      args: [],
    );
  }

  /// `求购订单en`
  String get wantOrder {
    return Intl.message(
      '求购订单en',
      name: 'wantOrder',
      desc: '',
      args: [],
    );
  }

  /// `供应订单en`
  String get supplyOrder {
    return Intl.message(
      '供应订单en',
      name: 'supplyOrder',
      desc: '',
      args: [],
    );
  }

  /// `未知订单类型en`
  String get unknownOrderType {
    return Intl.message(
      '未知订单类型en',
      name: 'unknownOrderType',
      desc: '',
      args: [],
    );
  }

  /// `余额支付en`
  String get balancePay {
    return Intl.message(
      '余额支付en',
      name: 'balancePay',
      desc: '',
      args: [],
    );
  }

  /// `支付宝支付en`
  String get aliPay {
    return Intl.message(
      '支付宝支付en',
      name: 'aliPay',
      desc: '',
      args: [],
    );
  }

  /// `微信支付en`
  String get wechatPay {
    return Intl.message(
      '微信支付en',
      name: 'wechatPay',
      desc: '',
      args: [],
    );
  }

  /// `未知方式en`
  String get unknownWay {
    return Intl.message(
      '未知方式en',
      name: 'unknownWay',
      desc: '',
      args: [],
    );
  }

  /// `继续支付en`
  String get continuePay {
    return Intl.message(
      '继续支付en',
      name: 'continuePay',
      desc: '',
      args: [],
    );
  }

  /// `等待买家支付en`
  String get waitBuyerPay {
    return Intl.message(
      '等待买家支付en',
      name: 'waitBuyerPay',
      desc: '',
      args: [],
    );
  }

  /// `等待您报价en`
  String get waitYourOffer {
    return Intl.message(
      '等待您报价en',
      name: 'waitYourOffer',
      desc: '',
      args: [],
    );
  }

  /// `立即发送报价en`
  String get immediatelySendOffer {
    return Intl.message(
      '立即发送报价en',
      name: 'immediatelySendOffer',
      desc: '',
      args: [],
    );
  }

  /// `等待买家报价en`
  String get waitBuyerOffer {
    return Intl.message(
      '等待买家报价en',
      name: 'waitBuyerOffer',
      desc: '',
      args: [],
    );
  }

  /// `等待您确认报价en`
  String get waitYouConfirmOffer {
    return Intl.message(
      '等待您确认报价en',
      name: 'waitYouConfirmOffer',
      desc: '',
      args: [],
    );
  }

  /// `等待您发货en`
  String get waitYourSend {
    return Intl.message(
      '等待您发货en',
      name: 'waitYourSend',
      desc: '',
      args: [],
    );
  }

  /// `等待您收货en`
  String get waitYourReceive {
    return Intl.message(
      '等待您收货en',
      name: 'waitYourReceive',
      desc: '',
      args: [],
    );
  }

  /// `立即收货en`
  String get immediatelyReceive {
    return Intl.message(
      '立即收货en',
      name: 'immediatelyReceive',
      desc: '',
      args: [],
    );
  }

  /// `前往Steam发货en`
  String get turnToSteamSend {
    return Intl.message(
      '前往Steam发货en',
      name: 'turnToSteamSend',
      desc: '',
      args: [],
    );
  }

  /// `等待买家收货en`
  String get waitBuyerReceive {
    return Intl.message(
      '等待买家收货en',
      name: 'waitBuyerReceive',
      desc: '',
      args: [],
    );
  }

  /// `前往令牌确认en`
  String get turnToConfirm {
    return Intl.message(
      '前往令牌确认en',
      name: 'turnToConfirm',
      desc: '',
      args: [],
    );
  }

  /// `订单详情en`
  String get orderDetail {
    return Intl.message(
      '订单详情en',
      name: 'orderDetail',
      desc: '',
      args: [],
    );
  }

  /// `买家en`
  String get buyer {
    return Intl.message(
      '买家en',
      name: 'buyer',
      desc: '',
      args: [],
    );
  }

  /// `卖家en`
  String get seller {
    return Intl.message(
      '卖家en',
      name: 'seller',
      desc: '',
      args: [],
    );
  }

  /// `买家加入Steam：en`
  String get buyerJoinSteam {
    return Intl.message(
      '买家加入Steam：en',
      name: 'buyerJoinSteam',
      desc: '',
      args: [],
    );
  }

  /// `卖家加入Steam：en`
  String get sellerJoinSteam {
    return Intl.message(
      '卖家加入Steam：en',
      name: 'sellerJoinSteam',
      desc: '',
      args: [],
    );
  }

  /// `缺少买卖方时间en`
  String get lackBuyerAndSellerTime {
    return Intl.message(
      '缺少买卖方时间en',
      name: 'lackBuyerAndSellerTime',
      desc: '',
      args: [],
    );
  }

  /// `过期时间en`
  String get expiresTime {
    return Intl.message(
      '过期时间en',
      name: 'expiresTime',
      desc: '',
      args: [],
    );
  }

  /// `未知错误en`
  String get unknownError {
    return Intl.message(
      '未知错误en',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `succeed`
  String get success {
    return Intl.message(
      'succeed',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `failed`
  String get fail {
    return Intl.message(
      'failed',
      name: 'fail',
      desc: '',
      args: [],
    );
  }

  /// `确定en`
  String get commonBtnTitleConfirm {
    return Intl.message(
      '确定en',
      name: 'commonBtnTitleConfirm',
      desc: '',
      args: [],
    );
  }

  /// `重置en`
  String get commonBtnTitleReset {
    return Intl.message(
      '重置en',
      name: 'commonBtnTitleReset',
      desc: '',
      args: [],
    );
  }

  /// `请输入模板编号0-1000en`
  String get hintTextInputTemplateNumber {
    return Intl.message(
      '请输入模板编号0-1000en',
      name: 'hintTextInputTemplateNumber',
      desc: '',
      args: [],
    );
  }

  /// `最低价en`
  String get hintTextInputMinPrice {
    return Intl.message(
      '最低价en',
      name: 'hintTextInputMinPrice',
      desc: '',
      args: [],
    );
  }

  /// `最高价en`
  String get hintTextInputMaxPrice {
    return Intl.message(
      '最高价en',
      name: 'hintTextInputMaxPrice',
      desc: '',
      args: [],
    );
  }

  /// `请输入价格en`
  String get hintTextInputPrice {
    return Intl.message(
      '请输入价格en',
      name: 'hintTextInputPrice',
      desc: '',
      args: [],
    );
  }

  /// `页面初始化错误en`
  String get pageInitError {
    return Intl.message(
      '页面初始化错误en',
      name: 'pageInitError',
      desc: '',
      args: [],
    );
  }

  /// `饰品交易en`
  String get ornamentsTransaction {
    return Intl.message(
      '饰品交易en',
      name: 'ornamentsTransaction',
      desc: '',
      args: [],
    );
  }

  /// `订单类型en`
  String get orderType {
    return Intl.message(
      '订单类型en',
      name: 'orderType',
      desc: '',
      args: [],
    );
  }

  /// `订单编号en`
  String get orderNumber {
    return Intl.message(
      '订单编号en',
      name: 'orderNumber',
      desc: '',
      args: [],
    );
  }

  /// `订单时间en`
  String get orderTime {
    return Intl.message(
      '订单时间en',
      name: 'orderTime',
      desc: '',
      args: [],
    );
  }

  /// `复制en`
  String get copy {
    return Intl.message(
      '复制en',
      name: 'copy',
      desc: '',
      args: [],
    );
  }

  /// `复制成功en`
  String get copySuc {
    return Intl.message(
      '复制成功en',
      name: 'copySuc',
      desc: '',
      args: [],
    );
  }

  /// `复制失败en`
  String get copyFail {
    return Intl.message(
      '复制失败en',
      name: 'copyFail',
      desc: '',
      args: [],
    );
  }

  /// `购买价格en`
  String get buyPrice {
    return Intl.message(
      '购买价格en',
      name: 'buyPrice',
      desc: '',
      args: [],
    );
  }

  /// `实际收入en`
  String get realIncome {
    return Intl.message(
      '实际收入en',
      name: 'realIncome',
      desc: '',
      args: [],
    );
  }

  /// `支付方式en`
  String get payType {
    return Intl.message(
      '支付方式en',
      name: 'payType',
      desc: '',
      args: [],
    );
  }

  /// `交易成功en`
  String get tradeSuc {
    return Intl.message(
      '交易成功en',
      name: 'tradeSuc',
      desc: '',
      args: [],
    );
  }

  /// `交易结束en`
  String get tradeEnd {
    return Intl.message(
      '交易结束en',
      name: 'tradeEnd',
      desc: '',
      args: [],
    );
  }

  /// `求购价格en`
  String get wantPrice {
    return Intl.message(
      '求购价格en',
      name: 'wantPrice',
      desc: '',
      args: [],
    );
  }

  /// `Sale from Steam`
  String get fromSteamRelease {
    return Intl.message(
      'Sale from Steam',
      name: 'fromSteamRelease',
      desc: '',
      args: [],
    );
  }

  /// `On sale`
  String get selling {
    return Intl.message(
      'On sale',
      name: 'selling',
      desc: '',
      args: [],
    );
  }

  /// `total count`
  String get pieceNumber {
    return Intl.message(
      'total count',
      name: 'pieceNumber',
      desc: '',
      args: [],
    );
  }

  /// `values`
  String get estimatePrice {
    return Intl.message(
      'values',
      name: 'estimatePrice',
      desc: '',
      args: [],
    );
  }

  /// `default sort`
  String get filterSortDefault {
    return Intl.message(
      'default sort',
      name: 'filterSortDefault',
      desc: '',
      args: [],
    );
  }

  /// `latest`
  String get filterSortLastedRelease {
    return Intl.message(
      'latest',
      name: 'filterSortLastedRelease',
      desc: '',
      args: [],
    );
  }

  /// `lowest price`
  String get filterSortPriceAscending {
    return Intl.message(
      'lowest price',
      name: 'filterSortPriceAscending',
      desc: '',
      args: [],
    );
  }

  /// `highest price`
  String get filterSortPriceDescending {
    return Intl.message(
      'highest price',
      name: 'filterSortPriceDescending',
      desc: '',
      args: [],
    );
  }

  /// `highest float`
  String get filterSortAbrasionAscending {
    return Intl.message(
      'highest float',
      name: 'filterSortAbrasionAscending',
      desc: '',
      args: [],
    );
  }

  /// `lowest float`
  String get filterSortAbrasionDescending {
    return Intl.message(
      'lowest float',
      name: 'filterSortAbrasionDescending',
      desc: '',
      args: [],
    );
  }

  /// `store status`
  String get storeStatus {
    return Intl.message(
      'store status',
      name: 'storeStatus',
      desc: '',
      args: [],
    );
  }

  /// `online`
  String get onLine {
    return Intl.message(
      'online',
      name: 'onLine',
      desc: '',
      args: [],
    );
  }

  /// `offline`
  String get offLine {
    return Intl.message(
      'offline',
      name: 'offLine',
      desc: '',
      args: [],
    );
  }

  /// `饰品目录en`
  String get ornamentsCatalogue {
    return Intl.message(
      '饰品目录en',
      name: 'ornamentsCatalogue',
      desc: '',
      args: [],
    );
  }

  /// `热门推荐en`
  String get hotRecommend {
    return Intl.message(
      '热门推荐en',
      name: 'hotRecommend',
      desc: '',
      args: [],
    );
  }

  /// `发现好饰品en`
  String get hotRecommendTitle {
    return Intl.message(
      '发现好饰品en',
      name: 'hotRecommendTitle',
      desc: '',
      args: [],
    );
  }

  /// `精选饰品en`
  String get carefullyOrnaments {
    return Intl.message(
      '精选饰品en',
      name: 'carefullyOrnaments',
      desc: '',
      args: [],
    );
  }

  /// `饰品筛选en`
  String get carefullyOrnamentsTitle {
    return Intl.message(
      '饰品筛选en',
      name: 'carefullyOrnamentsTitle',
      desc: '',
      args: [],
    );
  }

  /// `更多en`
  String get more {
    return Intl.message(
      '更多en',
      name: 'more',
      desc: '',
      args: [],
    );
  }

  /// `参考价：en`
  String get referencePrice {
    return Intl.message(
      '参考价：en',
      name: 'referencePrice',
      desc: '',
      args: [],
    );
  }

  /// `当前在售en`
  String get currentSelling {
    return Intl.message(
      '当前在售en',
      name: 'currentSelling',
      desc: '',
      args: [],
    );
  }

  /// `当前求购en`
  String get currentWanting {
    return Intl.message(
      '当前求购en',
      name: 'currentWanting',
      desc: '',
      args: [],
    );
  }

  /// `我要求购en`
  String get wantToBuy {
    return Intl.message(
      '我要求购en',
      name: 'wantToBuy',
      desc: '',
      args: [],
    );
  }

  /// `历史走势en`
  String get commonBtnTitleHistoricalTrend {
    return Intl.message(
      '历史走势en',
      name: 'commonBtnTitleHistoricalTrend',
      desc: '',
      args: [],
    );
  }

  /// `成交历史en`
  String get commonBtnTitleDealHistory {
    return Intl.message(
      '成交历史en',
      name: 'commonBtnTitleDealHistory',
      desc: '',
      args: [],
    );
  }

  /// `改价en`
  String get commonBtnTitleChangePrice {
    return Intl.message(
      '改价en',
      name: 'commonBtnTitleChangePrice',
      desc: '',
      args: [],
    );
  }

  /// `供应en`
  String get commonBtnTitleSupply {
    return Intl.message(
      '供应en',
      name: 'commonBtnTitleSupply',
      desc: '',
      args: [],
    );
  }

  /// `终止en`
  String get commonBtnTitleTermination {
    return Intl.message(
      '终止en',
      name: 'commonBtnTitleTermination',
      desc: '',
      args: [],
    );
  }

  /// `终止求购en`
  String get terminationWant {
    return Intl.message(
      '终止求购en',
      name: 'terminationWant',
      desc: '',
      args: [],
    );
  }

  /// `预计解冻余额：en`
  String get estimatedUnfreezingBalance {
    return Intl.message(
      '预计解冻余额：en',
      name: 'estimatedUnfreezingBalance',
      desc: '',
      args: [],
    );
  }

  /// `确认终止en`
  String get confirmTermination {
    return Intl.message(
      '确认终止en',
      name: 'confirmTermination',
      desc: '',
      args: [],
    );
  }

  /// `求购已终止，余额已解冻en`
  String get wantHadEndBalanceHadThaw {
    return Intl.message(
      '求购已终止，余额已解冻en',
      name: 'wantHadEndBalanceHadThaw',
      desc: '',
      args: [],
    );
  }

  /// `当前饰品求购有订单在进行中，无法终止。请在订单完成后再终止求购。en`
  String get hadWantingNoNewWanting {
    return Intl.message(
      '当前饰品求购有订单在进行中，无法终止。请在订单完成后再终止求购。en',
      name: 'hadWantingNoNewWanting',
      desc: '',
      args: [],
    );
  }

  /// `查看求购en`
  String get lookWant {
    return Intl.message(
      '查看求购en',
      name: 'lookWant',
      desc: '',
      args: [],
    );
  }

  /// `返回en`
  String get commonBtnTitleBack {
    return Intl.message(
      '返回en',
      name: 'commonBtnTitleBack',
      desc: '',
      args: [],
    );
  }

  /// `总求购{param1}件，已完成{param2}件，是否终止订单en`
  String endWantingToolTips(Object param1, Object param2) {
    return Intl.message(
      '总求购$param1件，已完成$param2件，是否终止订单en',
      name: 'endWantingToolTips',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `当前最高en`
  String get currentHighest {
    return Intl.message(
      '当前最高en',
      name: 'currentHighest',
      desc: '',
      args: [],
    );
  }

  /// `求购供应en`
  String get wantSupply {
    return Intl.message(
      '求购供应en',
      name: 'wantSupply',
      desc: '',
      args: [],
    );
  }

  /// `我的库存en`
  String get myInventory {
    return Intl.message(
      '我的库存en',
      name: 'myInventory',
      desc: '',
      args: [],
    );
  }

  /// `供应，发起报价en`
  String get supplyAndSendOffer {
    return Intl.message(
      '供应，发起报价en',
      name: 'supplyAndSendOffer',
      desc: '',
      args: [],
    );
  }

  /// `数量en`
  String get number {
    return Intl.message(
      '数量en',
      name: 'number',
      desc: '',
      args: [],
    );
  }

  /// `手续费en`
  String get serviceCharge {
    return Intl.message(
      '手续费en',
      name: 'serviceCharge',
      desc: '',
      args: [],
    );
  }

  /// `确认供应en`
  String get confirmProvide {
    return Intl.message(
      '确认供应en',
      name: 'confirmProvide',
      desc: '',
      args: [],
    );
  }

  /// `请前往出售记录查看订单失败原因。en`
  String get toSellOrderLookFailReason {
    return Intl.message(
      '请前往出售记录查看订单失败原因。en',
      name: 'toSellOrderLookFailReason',
      desc: '',
      args: [],
    );
  }

  /// `查看订单en`
  String get lookOrder {
    return Intl.message(
      '查看订单en',
      name: 'lookOrder',
      desc: '',
      args: [],
    );
  }

  /// `前往Steam令牌确认en`
  String get toSteamConfirm {
    return Intl.message(
      '前往Steam令牌确认en',
      name: 'toSteamConfirm',
      desc: '',
      args: [],
    );
  }

  /// `报价发送成功，需要您30分钟内前往steam令牌确认，否则取消您的供应权限。en`
  String get sendSucAndThirtyMinutesToConfirm {
    return Intl.message(
      '报价发送成功，需要您30分钟内前往steam令牌确认，否则取消您的供应权限。en',
      name: 'sendSucAndThirtyMinutesToConfirm',
      desc: '',
      args: [],
    );
  }

  /// `注意核对买家Steam信息，确认后，请等待买家接受报价en`
  String get checkBuyerMsgAndWaitBuyerReceive {
    return Intl.message(
      '注意核对买家Steam信息，确认后，请等待买家接受报价en',
      name: 'checkBuyerMsgAndWaitBuyerReceive',
      desc: '',
      args: [],
    );
  }

  /// `对方加入Steam日期：en`
  String get otherPartyJoinSteamTime {
    return Intl.message(
      '对方加入Steam日期：en',
      name: 'otherPartyJoinSteamTime',
      desc: '',
      args: [],
    );
  }

  /// `最近en`
  String get recently {
    return Intl.message(
      '最近en',
      name: 'recently',
      desc: '',
      args: [],
    );
  }

  /// `天en`
  String get day {
    return Intl.message(
      '天en',
      name: 'day',
      desc: '',
      args: [],
    );
  }

  /// `最低价格en`
  String get minPrice {
    return Intl.message(
      '最低价格en',
      name: 'minPrice',
      desc: '',
      args: [],
    );
  }

  /// `最高价格en`
  String get maxPrice {
    return Intl.message(
      '最高价格en',
      name: 'maxPrice',
      desc: '',
      args: [],
    );
  }

  /// `求购单价en`
  String get wantUnitPrice {
    return Intl.message(
      '求购单价en',
      name: 'wantUnitPrice',
      desc: '',
      args: [],
    );
  }

  /// `求购数量en`
  String get wantNum {
    return Intl.message(
      '求购数量en',
      name: 'wantNum',
      desc: '',
      args: [],
    );
  }

  /// `求购须知en`
  String get wantInstructions {
    return Intl.message(
      '求购须知en',
      name: 'wantInstructions',
      desc: '',
      args: [],
    );
  }

  /// `1.卖家发起供应报价后，您（求购方）需要在{time}内接受报价，en`
  String wantNoticeFirst(Object time) {
    return Intl.message(
      '1.卖家发起供应报价后，您（求购方）需要在$time内接受报价，en',
      name: 'wantNoticeFirst',
      desc: '',
      args: [time],
    );
  }

  /// `否则扣除2%求购金额给卖家作为补偿。en`
  String get wantNoticeFirstSuffix {
    return Intl.message(
      '否则扣除2%求购金额给卖家作为补偿。en',
      name: 'wantNoticeFirstSuffix',
      desc: '',
      args: [],
    );
  }

  /// `2.请不要修改和取消报价，将导致永久封禁求购功能。en`
  String get wantNoticeSecond {
    return Intl.message(
      '2.请不要修改和取消报价，将导致永久封禁求购功能。en',
      name: 'wantNoticeSecond',
      desc: '',
      args: [],
    );
  }

  /// `3.请合理使用求购功能，避免频繁发起和取消求购。en`
  String get wantNoticeThird {
    return Intl.message(
      '3.请合理使用求购功能，避免频繁发起和取消求购。en',
      name: 'wantNoticeThird',
      desc: '',
      args: [],
    );
  }

  /// `创建求购成功en`
  String get createWantResultToast {
    return Intl.message(
      '创建求购成功en',
      name: 'createWantResultToast',
      desc: '',
      args: [],
    );
  }

  /// `正在求购en`
  String get wanting {
    return Intl.message(
      '正在求购en',
      name: 'wanting',
      desc: '',
      args: [],
    );
  }

  /// `求购记录en`
  String get wantRecords {
    return Intl.message(
      '求购记录en',
      name: 'wantRecords',
      desc: '',
      args: [],
    );
  }

  /// `发起求购en`
  String get wantLaunch {
    return Intl.message(
      '发起求购en',
      name: 'wantLaunch',
      desc: '',
      args: [],
    );
  }

  /// `件饰品，冻结金额en`
  String get wantFrozenAmount {
    return Intl.message(
      '件饰品，冻结金额en',
      name: 'wantFrozenAmount',
      desc: '',
      args: [],
    );
  }

  /// `无效求购en`
  String get invalidWant {
    return Intl.message(
      '无效求购en',
      name: 'invalidWant',
      desc: '',
      args: [],
    );
  }

  /// `已退款 - 补偿供应方2%en`
  String get wantStopCompensateProvide {
    return Intl.message(
      '已退款 - 补偿供应方2%en',
      name: 'wantStopCompensateProvide',
      desc: '',
      args: [],
    );
  }

  /// `发货失败en`
  String get sendError {
    return Intl.message(
      '发货失败en',
      name: 'sendError',
      desc: '',
      args: [],
    );
  }

  /// `付款en`
  String get payment {
    return Intl.message(
      '付款en',
      name: 'payment',
      desc: '',
      args: [],
    );
  }

  /// `您支付成功后，请5分钟内发送Steam报价，卖家将在{time}内发货en`
  String buyPaymentNotice(Object time) {
    return Intl.message(
      '您支付成功后，请5分钟内发送Steam报价，卖家将在$time内发货en',
      name: 'buyPaymentNotice',
      desc: '',
      args: [time],
    );
  }

  /// `包含不可提现余额en`
  String get includeNonWithdrawalBalance {
    return Intl.message(
      '包含不可提现余额en',
      name: 'includeNonWithdrawalBalance',
      desc: '',
      args: [],
    );
  }

  /// `支付en`
  String get pay {
    return Intl.message(
      '支付en',
      name: 'pay',
      desc: '',
      args: [],
    );
  }

  /// `支付成功en`
  String get paymentSuccessful {
    return Intl.message(
      '支付成功en',
      name: 'paymentSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。en`
  String get paySucSendOfferNotice {
    return Intl.message(
      '向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。en',
      name: 'paySucSendOfferNotice',
      desc: '',
      args: [],
    );
  }

  /// `发送报价en`
  String get sendOffer {
    return Intl.message(
      '发送报价en',
      name: 'sendOffer',
      desc: '',
      args: [],
    );
  }

  /// `报价发送成功en`
  String get sendOfferSuc {
    return Intl.message(
      '报价发送成功en',
      name: 'sendOfferSuc',
      desc: '',
      args: [],
    );
  }

  /// `请等待卖家回应报价，后续无需再确认。en`
  String get sendOfferSucNotice {
    return Intl.message(
      '请等待卖家回应报价，后续无需再确认。en',
      name: 'sendOfferSucNotice',
      desc: '',
      args: [],
    );
  }

  /// `关闭en`
  String get close {
    return Intl.message(
      '关闭en',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `确认报价en`
  String get confirmOffer {
    return Intl.message(
      '确认报价en',
      name: 'confirmOffer',
      desc: '',
      args: [],
    );
  }

  /// `其他en`
  String get other {
    return Intl.message(
      '其他en',
      name: 'other',
      desc: '',
      args: [],
    );
  }

  /// `确认求购en`
  String get confirmWant {
    return Intl.message(
      '确认求购en',
      name: 'confirmWant',
      desc: '',
      args: [],
    );
  }

  /// `发布求购成功en`
  String get releaseWantSuc {
    return Intl.message(
      '发布求购成功en',
      name: 'releaseWantSuc',
      desc: '',
      args: [],
    );
  }

  /// `最低售价en`
  String get minSellPrice {
    return Intl.message(
      '最低售价en',
      name: 'minSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `求购最高en`
  String get maxWantPrice {
    return Intl.message(
      '求购最高en',
      name: 'maxWantPrice',
      desc: '',
      args: [],
    );
  }

  /// `饰品上架en`
  String get goodsToTheShelves {
    return Intl.message(
      '饰品上架en',
      name: 'goodsToTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `上架en`
  String get toTheShelves {
    return Intl.message(
      '上架en',
      name: 'toTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `上架确认en`
  String get toTheShelvesConfirm {
    return Intl.message(
      '上架确认en',
      name: 'toTheShelvesConfirm',
      desc: '',
      args: [],
    );
  }

  /// `下架en`
  String get downTheShelves {
    return Intl.message(
      '下架en',
      name: 'downTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `下架确认en`
  String get downTheShelvesConfirm {
    return Intl.message(
      '下架确认en',
      name: 'downTheShelvesConfirm',
      desc: '',
      args: [],
    );
  }

  /// `一键定价en`
  String get oneKeyFixPrice {
    return Intl.message(
      '一键定价en',
      name: 'oneKeyFixPrice',
      desc: '',
      args: [],
    );
  }

  /// `请确认全部价格en`
  String get pleaseConfirmAllPrice {
    return Intl.message(
      '请确认全部价格en',
      name: 'pleaseConfirmAllPrice',
      desc: '',
      args: [],
    );
  }

  /// `成功上架 {param1} 件，失败 {param2} 件en`
  String toTheShelvesResultNumberNotice(Object param1, Object param2) {
    return Intl.message(
      '成功上架 $param1 件，失败 $param2 件en',
      name: 'toTheShelvesResultNumberNotice',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `饰品改价en`
  String get goodsChangePrice {
    return Intl.message(
      '饰品改价en',
      name: 'goodsChangePrice',
      desc: '',
      args: [],
    );
  }

  /// `确认改价en`
  String get confirmChangePrice {
    return Intl.message(
      '确认改价en',
      name: 'confirmChangePrice',
      desc: '',
      args: [],
    );
  }

  /// `成功改价 {param1} 件，失败 {param2} 件en`
  String changePriceResultNumberNotice(Object param1, Object param2) {
    return Intl.message(
      '成功改价 $param1 件，失败 $param2 件en',
      name: 'changePriceResultNumberNotice',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `成功下架 {param1} 件，失败 {param2} 件en`
  String successDownTheShelvesResultNumberNotice(Object param1, Object param2) {
    return Intl.message(
      '成功下架 $param1 件，失败 $param2 件en',
      name: 'successDownTheShelvesResultNumberNotice',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `确认下架选中的饰品吗？（共{ {param1} }件）en`
  String confirmDownTheShelvesSelectedGoods(Object param1) {
    return Intl.message(
      '确认下架选中的饰品吗？（共{ $param1 }件）en',
      name: 'confirmDownTheShelvesSelectedGoods',
      desc: '',
      args: [param1],
    );
  }

  /// `请选择需要下架的饰品en`
  String get selectDownTheShelvesGoods {
    return Intl.message(
      '请选择需要下架的饰品en',
      name: 'selectDownTheShelvesGoods',
      desc: '',
      args: [],
    );
  }

  /// `请选择需要改价的饰品en`
  String get selectNeedChangePriceGoods {
    return Intl.message(
      '请选择需要改价的饰品en',
      name: 'selectNeedChangePriceGoods',
      desc: '',
      args: [],
    );
  }

  /// `全选en`
  String get allSelect {
    return Intl.message(
      '全选en',
      name: 'allSelect',
      desc: '',
      args: [],
    );
  }

  /// `预收益en`
  String get preIncome {
    return Intl.message(
      '预收益en',
      name: 'preIncome',
      desc: '',
      args: [],
    );
  }

  /// `在售en`
  String get sellingThird {
    return Intl.message(
      '在售en',
      name: 'sellingThird',
      desc: '',
      args: [],
    );
  }

  /// `Steam信息不完善en`
  String get steamIncompleteInformation {
    return Intl.message(
      'Steam信息不完善en',
      name: 'steamIncompleteInformation',
      desc: '',
      args: [],
    );
  }

  /// `完善Steam信息en`
  String get steamPerfectInformation {
    return Intl.message(
      '完善Steam信息en',
      name: 'steamPerfectInformation',
      desc: '',
      args: [],
    );
  }

  /// `搜索历史en`
  String get searchHistory {
    return Intl.message(
      '搜索历史en',
      name: 'searchHistory',
      desc: '',
      args: [],
    );
  }

  /// `磨损：{code}`
  String webAbrasion(Object code) {
    return Intl.message(
      '磨损：$code',
      name: 'webAbrasion',
      desc: '',
      args: [code],
    );
  }

  /// `baht`
  String get monetaryUnit {
    return Intl.message(
      'baht',
      name: 'monetaryUnit',
      desc: '',
      args: [],
    );
  }

  /// `请选择供应的物品en`
  String get selectSupplyGoods {
    return Intl.message(
      '请选择供应的物品en',
      name: 'selectSupplyGoods',
      desc: '',
      args: [],
    );
  }

  /// `已失效en`
  String get hadInvalid {
    return Intl.message(
      '已失效en',
      name: 'hadInvalid',
      desc: '',
      args: [],
    );
  }

  /// `登录 / 注册en`
  String get loginOrRegister {
    return Intl.message(
      '登录 / 注册en',
      name: 'loginOrRegister',
      desc: '',
      args: [],
    );
  }

  /// `$`
  String get currencySymbol {
    return Intl.message(
      '\$',
      name: 'currencySymbol',
      desc: '',
      args: [],
    );
  }

  /// `通过Steam登录en`
  String get loginBySteam {
    return Intl.message(
      '通过Steam登录en',
      name: 'loginBySteam',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO交易流程en`
  String get transactionProcessCS2GO {
    return Intl.message(
      'CS2GO交易流程en',
      name: 'transactionProcessCS2GO',
      desc: '',
      args: [],
    );
  }

  /// `交易基本流程en`
  String get transactionBasicProcess {
    return Intl.message(
      '交易基本流程en',
      name: 'transactionBasicProcess',
      desc: '',
      args: [],
    );
  }

  /// `1.卖家从Steam库存上架；en`
  String get transactionProcessInfoFirst {
    return Intl.message(
      '1.卖家从Steam库存上架；en',
      name: 'transactionProcessInfoFirst',
      desc: '',
      args: [],
    );
  }

  /// `2.买家付款到CS2GO；en`
  String get transactionProcessInfoSecond {
    return Intl.message(
      '2.买家付款到CS2GO；en',
      name: 'transactionProcessInfoSecond',
      desc: '',
      args: [],
    );
  }

  /// `3.买家在CS2GO App内给卖家发起Steam交易报价；en`
  String get transactionProcessInfoThird {
    return Intl.message(
      '3.买家在CS2GO App内给卖家发起Steam交易报价；en',
      name: 'transactionProcessInfoThird',
      desc: '',
      args: [],
    );
  }

  /// `4.卖价回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。en`
  String get transactionProcessInfoFourth {
    return Intl.message(
      '4.卖价回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。en',
      name: 'transactionProcessInfoFourth',
      desc: '',
      args: [],
    );
  }

  /// `继续学习en`
  String get continueLearning {
    return Intl.message(
      '继续学习en',
      name: 'continueLearning',
      desc: '',
      args: [],
    );
  }

  /// `快速出售流程en`
  String get quickSellProcess {
    return Intl.message(
      '快速出售流程en',
      name: 'quickSellProcess',
      desc: '',
      args: [],
    );
  }

  /// `1.买家发布求购信息；en`
  String get quickSellProcessInfoFirst {
    return Intl.message(
      '1.买家发布求购信息；en',
      name: 'quickSellProcessInfoFirst',
      desc: '',
      args: [],
    );
  }

  /// `2.CS2GO冻结买家求购价值同等余额；en`
  String get quickSellProcessInfoSecond {
    return Intl.message(
      '2.CS2GO冻结买家求购价值同等余额；en',
      name: 'quickSellProcessInfoSecond',
      desc: '',
      args: [],
    );
  }

  /// `3.卖家在CS2GO APP内向买家发起Steam交易报价；en`
  String get quickSellProcessInfoThird {
    return Intl.message(
      '3.卖家在CS2GO APP内向买家发起Steam交易报价；en',
      name: 'quickSellProcessInfoThird',
      desc: '',
      args: [],
    );
  }

  /// `4.买家回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。en`
  String get quickSellProcessInfoFourth {
    return Intl.message(
      '4.买家回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。en',
      name: 'quickSellProcessInfoFourth',
      desc: '',
      args: [],
    );
  }

  /// `我明白了en`
  String get iSee {
    return Intl.message(
      '我明白了en',
      name: 'iSee',
      desc: '',
      args: [],
    );
  }

  /// `返回上一步en`
  String get backToPreviousStep {
    return Intl.message(
      '返回上一步en',
      name: 'backToPreviousStep',
      desc: '',
      args: [],
    );
  }

  /// `请选择需要上架的饰品en`
  String get selectGoodsToSell {
    return Intl.message(
      '请选择需要上架的饰品en',
      name: 'selectGoodsToSell',
      desc: '',
      args: [],
    );
  }

  /// `该物品不可交易en`
  String get goodsUnavailable {
    return Intl.message(
      '该物品不可交易en',
      name: 'goodsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `该物品上架中en`
  String get goodsSelling {
    return Intl.message(
      '该物品上架中en',
      name: 'goodsSelling',
      desc: '',
      args: [],
    );
  }

  /// `该物品冷却中en`
  String get goodsCDing {
    return Intl.message(
      '该物品冷却中en',
      name: 'goodsCDing',
      desc: '',
      args: [],
    );
  }

  /// `请在交易前完成以下设置en`
  String get pleaseFinishSetBeforeTransaction {
    return Intl.message(
      '请在交易前完成以下设置en',
      name: 'pleaseFinishSetBeforeTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Steam 库存公开`
  String get inventoryDisclosureSteam {
    return Intl.message(
      'Steam 库存公开',
      name: 'inventoryDisclosureSteam',
      desc: '',
      args: [],
    );
  }

  /// `已公开en`
  String get published {
    return Intl.message(
      '已公开en',
      name: 'published',
      desc: '',
      args: [],
    );
  }

  /// `未公开en`
  String get unpublished {
    return Intl.message(
      '未公开en',
      name: 'unpublished',
      desc: '',
      args: [],
    );
  }

  /// `Steam 交易链接en`
  String get tradeUrlSteam {
    return Intl.message(
      'Steam 交易链接en',
      name: 'tradeUrlSteam',
      desc: '',
      args: [],
    );
  }

  /// `需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。en`
  String get getApiKeyReasonTips {
    return Intl.message(
      '需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。en',
      name: 'getApiKeyReasonTips',
      desc: '',
      args: [],
    );
  }

  /// `1.如果您未创建过 API KEY，点击获取前往设置（需开通Steam市场功能 充值5美元）en`
  String get getSteamInfoRemindFirst {
    return Intl.message(
      '1.如果您未创建过 API KEY，点击获取前往设置（需开通Steam市场功能 充值5美元）en',
      name: 'getSteamInfoRemindFirst',
      desc: '',
      args: [],
    );
  }

  /// `2.Steam账号需绑定令牌，并超过7天en`
  String get getSteamInfoRemindSecond {
    return Intl.message(
      '2.Steam账号需绑定令牌，并超过7天en',
      name: 'getSteamInfoRemindSecond',
      desc: '',
      args: [],
    );
  }

  /// `也请您注意请勿乱点击外站链接，防止API KEY被劫持en`
  String get getSteamInfoRemindHighlight {
    return Intl.message(
      '也请您注意请勿乱点击外站链接，防止API KEY被劫持en',
      name: 'getSteamInfoRemindHighlight',
      desc: '',
      args: [],
    );
  }

  /// `一键设置en`
  String get oneKeySet {
    return Intl.message(
      '一键设置en',
      name: 'oneKeySet',
      desc: '',
      args: [],
    );
  }

  /// `完成设置en`
  String get completeSetup {
    return Intl.message(
      '完成设置en',
      name: 'completeSetup',
      desc: '',
      args: [],
    );
  }

  /// `跳过en`
  String get skip {
    return Intl.message(
      '跳过en',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Steam注册时间：en`
  String get registrationTimeSteam {
    return Intl.message(
      'Steam注册时间：en',
      name: 'registrationTimeSteam',
      desc: '',
      args: [],
    );
  }

  /// `正常交易en`
  String get normalTransaction {
    return Intl.message(
      '正常交易en',
      name: 'normalTransaction',
      desc: '',
      args: [],
    );
  }

  /// `不可交易en`
  String get noneTransaction {
    return Intl.message(
      '不可交易en',
      name: 'noneTransaction',
      desc: '',
      args: [],
    );
  }

  /// `前往获取en`
  String get goToGet {
    return Intl.message(
      '前往获取en',
      name: 'goToGet',
      desc: '',
      args: [],
    );
  }

  /// `前往公开en`
  String get goToPublic {
    return Intl.message(
      '前往公开en',
      name: 'goToPublic',
      desc: '',
      args: [],
    );
  }

  /// `设置公开en`
  String get settingPublic {
    return Intl.message(
      '设置公开en',
      name: 'settingPublic',
      desc: '',
      args: [],
    );
  }

  /// `获取en`
  String get obtain {
    return Intl.message(
      '获取en',
      name: 'obtain',
      desc: '',
      args: [],
    );
  }

  /// `绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈en`
  String get bindSteamHadProblemRemind {
    return Intl.message(
      '绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈en',
      name: 'bindSteamHadProblemRemind',
      desc: '',
      args: [],
    );
  }

  /// `Session expired,please login again`
  String get loginFailureReminder {
    return Intl.message(
      'Session expired,please login again',
      name: 'loginFailureReminder',
      desc: '',
      args: [],
    );
  }

  /// `库存未公开，请手动设置en`
  String get inventoryNotDisclosedManualSetting {
    return Intl.message(
      '库存未公开，请手动设置en',
      name: 'inventoryNotDisclosedManualSetting',
      desc: '',
      args: [],
    );
  }

  /// `获取失败，请重试en`
  String get failedToGetPleaseTryAgain {
    return Intl.message(
      '获取失败，请重试en',
      name: 'failedToGetPleaseTryAgain',
      desc: '',
      args: [],
    );
  }

  /// `账号异常，请联系客服en`
  String get accountExceptionContactCustomerService {
    return Intl.message(
      '账号异常，请联系客服en',
      name: 'accountExceptionContactCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `API KEY未设置，请手动设置en`
  String get pleaseManualSettingAPIKey {
    return Intl.message(
      'API KEY未设置，请手动设置en',
      name: 'pleaseManualSettingAPIKey',
      desc: '',
      args: [],
    );
  }

  /// `报价状态核查中，请等待`
  String get pleaseWaitOfferCheck {
    return Intl.message(
      '报价状态核查中，请等待',
      name: 'pleaseWaitOfferCheck',
      desc: '',
      args: [],
    );
  }

  /// `需要验证`
  String get needVerify {
    return Intl.message(
      '需要验证',
      name: 'needVerify',
      desc: '',
      args: [],
    );
  }

  /// `需要验证您绑定的Steam账号，请登录完成验证`
  String get needVerifyYourSteamAccount {
    return Intl.message(
      '需要验证您绑定的Steam账号，请登录完成验证',
      name: 'needVerifyYourSteamAccount',
      desc: '',
      args: [],
    );
  }

  /// `前往登录`
  String get goLogin {
    return Intl.message(
      '前往登录',
      name: 'goLogin',
      desc: '',
      args: [],
    );
  }

  /// `流水明细en`
  String get flowDetails {
    return Intl.message(
      '流水明细en',
      name: 'flowDetails',
      desc: '',
      args: [],
    );
  }

  /// `售卖en`
  String get sellingGoods {
    return Intl.message(
      '售卖en',
      name: 'sellingGoods',
      desc: '',
      args: [],
    );
  }

  /// `饰品商城en`
  String get weaponMall {
    return Intl.message(
      '饰品商城en',
      name: 'weaponMall',
      desc: '',
      args: [],
    );
  }

  /// `Steam无法交易/未绑定令牌，无法开启店铺en`
  String get steamUnableToTradeShowMsg {
    return Intl.message(
      'Steam无法交易/未绑定令牌，无法开启店铺en',
      name: 'steamUnableToTradeShowMsg',
      desc: '',
      args: [],
    );
  }

  /// `设置 Steam en`
  String get steamConfig {
    return Intl.message(
      '设置 Steam en',
      name: 'steamConfig',
      desc: '',
      args: [],
    );
  }

  /// `Your on sale items and purchasing orders will unavailable when your store is offline,but items paid will not affected`
  String get shopOffLineShowMsg {
    return Intl.message(
      'Your on sale items and purchasing orders will unavailable when your store is offline,but items paid will not affected',
      name: 'shopOffLineShowMsg',
      desc: '',
      args: [],
    );
  }

  /// `检测到您的账号已违规，已封禁供应功能，请稍后再试en`
  String get accountViolationRemindMsg {
    return Intl.message(
      '检测到您的账号已违规，已封禁供应功能，请稍后再试en',
      name: 'accountViolationRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `供应封禁en`
  String get supplyViolation {
    return Intl.message(
      '供应封禁en',
      name: 'supplyViolation',
      desc: '',
      args: [],
    );
  }

  /// `查看帮助en`
  String get lookHelps {
    return Intl.message(
      '查看帮助en',
      name: 'lookHelps',
      desc: '',
      args: [],
    );
  }

  /// `单价en`
  String get unitPrice {
    return Intl.message(
      '单价en',
      name: 'unitPrice',
      desc: '',
      args: [],
    );
  }

  /// `求购总价en`
  String get wantTotalPrice {
    return Intl.message(
      '求购总价en',
      name: 'wantTotalPrice',
      desc: '',
      args: [],
    );
  }

  /// `用户协议en`
  String get userAgreement {
    return Intl.message(
      '用户协议en',
      name: 'userAgreement',
      desc: '',
      args: [],
    );
  }

  /// `隐私协议en`
  String get privacyAgreement {
    return Intl.message(
      '隐私协议en',
      name: 'privacyAgreement',
      desc: '',
      args: [],
    );
  }

  /// `cookie条款en`
  String get cookieClause {
    return Intl.message(
      'cookie条款en',
      name: 'cookieClause',
      desc: '',
      args: [],
    );
  }

  /// `账号信息en`
  String get accountMsg {
    return Intl.message(
      '账号信息en',
      name: 'accountMsg',
      desc: '',
      args: [],
    );
  }

  /// `报价助手en`
  String get quotationAssistant {
    return Intl.message(
      '报价助手en',
      name: 'quotationAssistant',
      desc: '',
      args: [],
    );
  }

  /// `发货和收货请核对对方Steam信息一致！！！en`
  String get quotationAssistantRemindMsg {
    return Intl.message(
      '发货和收货请核对对方Steam信息一致！！！en',
      name: 'quotationAssistantRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `将用于通知您的账号和交易信息en`
  String get bindPhoneRemindMsg {
    return Intl.message(
      '将用于通知您的账号和交易信息en',
      name: 'bindPhoneRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `确认绑定en`
  String get confirmBinding {
    return Intl.message(
      '确认绑定en',
      name: 'confirmBinding',
      desc: '',
      args: [],
    );
  }

  /// `verification code`
  String get codeVerification {
    return Intl.message(
      'verification code',
      name: 'codeVerification',
      desc: '',
      args: [],
    );
  }

  /// `resend`
  String get Resend {
    return Intl.message(
      'resend',
      name: 'Resend',
      desc: '',
      args: [],
    );
  }

  /// `send verification code`
  String get getCodeVerification {
    return Intl.message(
      'send verification code',
      name: 'getCodeVerification',
      desc: '',
      args: [],
    );
  }

  /// `Please type in your phone number`
  String get inputPhoneNumber {
    return Intl.message(
      'Please type in your phone number',
      name: 'inputPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please type in verification code`
  String get inputCodeVerification {
    return Intl.message(
      'Please type in verification code',
      name: 'inputCodeVerification',
      desc: '',
      args: [],
    );
  }

  /// `Please type in correct phone number`
  String get pleaseInputRealPhoneNumber {
    return Intl.message(
      'Please type in correct phone number',
      name: 'pleaseInputRealPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please type in correct verification code`
  String get pleaseInputRealCodeVerification {
    return Intl.message(
      'Please type in correct verification code',
      name: 'pleaseInputRealCodeVerification',
      desc: '',
      args: [],
    );
  }

  /// `Verification code is sent`
  String get codeVerificationHadSend {
    return Intl.message(
      'Verification code is sent',
      name: 'codeVerificationHadSend',
      desc: '',
      args: [],
    );
  }

  /// `Fail to send verification code`
  String get codeVerificationSendError {
    return Intl.message(
      'Fail to send verification code',
      name: 'codeVerificationSendError',
      desc: '',
      args: [],
    );
  }

  /// `此物品已无法交易en`
  String get goodsUnableToTrade {
    return Intl.message(
      '此物品已无法交易en',
      name: 'goodsUnableToTrade',
      desc: '',
      args: [],
    );
  }

  /// `账号封禁en`
  String get accountForbidden {
    return Intl.message(
      '账号封禁en',
      name: 'accountForbidden',
      desc: '',
      args: [],
    );
  }

  /// `检测到您绑定的steam账号【{account}】暂不能交易。无法使用购买，上架，求购，供应功能en`
  String yourAccountForbidden(Object account) {
    return Intl.message(
      '检测到您绑定的steam账号【$account】暂不能交易。无法使用购买，上架，求购，供应功能en',
      name: 'yourAccountForbidden',
      desc: '',
      args: [account],
    );
  }

  /// `购买禁封en`
  String get buyForbidden {
    return Intl.message(
      '购买禁封en',
      name: 'buyForbidden',
      desc: '',
      args: [],
    );
  }

  /// `检测到您的账号已违规，已禁封购买功能，请稍后再试en`
  String get yourAccountBuyForbidden {
    return Intl.message(
      '检测到您的账号已违规，已禁封购买功能，请稍后再试en',
      name: 'yourAccountBuyForbidden',
      desc: '',
      args: [],
    );
  }

  /// `库存上限en`
  String get inventoryFull {
    return Intl.message(
      '库存上限en',
      name: 'inventoryFull',
      desc: '',
      args: [],
    );
  }

  /// `steam csgo库存已达上限，请先清理库存后再进行购买。（清理后请前往饰品上架页面刷新库存）en`
  String get csgoInventoryFullPleaseCleanFirst {
    return Intl.message(
      'steam csgo库存已达上限，请先清理库存后再进行购买。（清理后请前往饰品上架页面刷新库存）en',
      name: 'csgoInventoryFullPleaseCleanFirst',
      desc: '',
      args: [],
    );
  }

  /// `当前存在购买订单过多，请稍后再试。en`
  String get tooMuchBuyOrderPleaseTryAgainLater {
    return Intl.message(
      '当前存在购买订单过多，请稍后再试。en',
      name: 'tooMuchBuyOrderPleaseTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `当前等待报价订单过多，无法发起新的购买订单。en`
  String get tooMuchOrderWaitingSendTrade {
    return Intl.message(
      '当前等待报价订单过多，无法发起新的购买订单。en',
      name: 'tooMuchOrderWaitingSendTrade',
      desc: '',
      args: [],
    );
  }

  /// `当前购买待支付订单过多，无法发起新的购买订单。en`
  String get tooMuchOrderWaitingPay {
    return Intl.message(
      '当前购买待支付订单过多，无法发起新的购买订单。en',
      name: 'tooMuchOrderWaitingPay',
      desc: '',
      args: [],
    );
  }

  /// `请前往购买记录查看订单失败原因，支付金额原路退回。en`
  String get pleaseFindReasonInOrderList {
    return Intl.message(
      '请前往购买记录查看订单失败原因，支付金额原路退回。en',
      name: 'pleaseFindReasonInOrderList',
      desc: '',
      args: [],
    );
  }

  /// `发送报价过于频繁或待处理报价过多，请稍后再试。en`
  String get sendTradeFrequentlyPleaseTryAgainLater {
    return Intl.message(
      '发送报价过于频繁或待处理报价过多，请稍后再试。en',
      name: 'sendTradeFrequentlyPleaseTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `发送报价成功en`
  String get sendTradeSuccess {
    return Intl.message(
      '发送报价成功en',
      name: 'sendTradeSuccess',
      desc: '',
      args: [],
    );
  }

  /// `发送报价中en`
  String get sendingTrade {
    return Intl.message(
      '发送报价中en',
      name: 'sendingTrade',
      desc: '',
      args: [],
    );
  }

  /// `可前往购买订单查看。en`
  String get canSeeInBuyList {
    return Intl.message(
      '可前往购买订单查看。en',
      name: 'canSeeInBuyList',
      desc: '',
      args: [],
    );
  }

  /// `余额不足en`
  String get balanceNotEnough {
    return Intl.message(
      '余额不足en',
      name: 'balanceNotEnough',
      desc: '',
      args: [],
    );
  }

  /// `操作失败，账号余额不足，请前往充值。en`
  String get operationFailPleaseRecharge {
    return Intl.message(
      '操作失败，账号余额不足，请前往充值。en',
      name: 'operationFailPleaseRecharge',
      desc: '',
      args: [],
    );
  }

  /// `您在操作前请先完善Steam信息en`
  String get pleaseFillSteamBeforeOperation {
    return Intl.message(
      '您在操作前请先完善Steam信息en',
      name: 'pleaseFillSteamBeforeOperation',
      desc: '',
      args: [],
    );
  }

  /// `饰品正在求购en`
  String get accessoryWanting {
    return Intl.message(
      '饰品正在求购en',
      name: 'accessoryWanting',
      desc: '',
      args: [],
    );
  }

  /// `饰品最多存在一个求购订单，请先终止后再发起新的求购订单。en`
  String get accessoryWantingPleaseTerminalIt {
    return Intl.message(
      '饰品最多存在一个求购订单，请先终止后再发起新的求购订单。en',
      name: 'accessoryWantingPleaseTerminalIt',
      desc: '',
      args: [],
    );
  }

  /// `终止求购失败en`
  String get terminalWantFail {
    return Intl.message(
      '终止求购失败en',
      name: 'terminalWantFail',
      desc: '',
      args: [],
    );
  }

  /// `库存未公开en`
  String get inventoryInvisible {
    return Intl.message(
      '库存未公开en',
      name: 'inventoryInvisible',
      desc: '',
      args: [],
    );
  }

  /// `检测到您的steam库存没有公开，请先设置为公开（设置生效后存在延迟）en`
  String get yourSteamInventoryInvisiblePleaseOpenIt {
    return Intl.message(
      '检测到您的steam库存没有公开，请先设置为公开（设置生效后存在延迟）en',
      name: 'yourSteamInventoryInvisiblePleaseOpenIt',
      desc: '',
      args: [],
    );
  }

  /// `求购信息已过期，请刷新页面en`
  String get wantExpirePleaseReload {
    return Intl.message(
      '求购信息已过期，请刷新页面en',
      name: 'wantExpirePleaseReload',
      desc: '',
      args: [],
    );
  }

  /// `可前往出售订单查看。en`
  String get canSeeInSellList {
    return Intl.message(
      '可前往出售订单查看。en',
      name: 'canSeeInSellList',
      desc: '',
      args: [],
    );
  }

  /// `店铺封禁en`
  String get shopForbidden {
    return Intl.message(
      '店铺封禁en',
      name: 'shopForbidden',
      desc: '',
      args: [],
    );
  }

  /// `店铺已封禁，已上架物品不会进行展示，无法上架新物品en`
  String get shopForbiddenGoodsInvisibleAndCannotSell {
    return Intl.message(
      '店铺已封禁，已上架物品不会进行展示，无法上架新物品en',
      name: 'shopForbiddenGoodsInvisibleAndCannotSell',
      desc: '',
      args: [],
    );
  }

  /// `已超过在售数量限制en`
  String get sellCountLimited {
    return Intl.message(
      '已超过在售数量限制en',
      name: 'sellCountLimited',
      desc: '',
      args: [],
    );
  }

  /// `店铺已离线，上架物品不会进行展示，是否继续上架？en`
  String get shopOfflineAreYouSureSell {
    return Intl.message(
      '店铺已离线，上架物品不会进行展示，是否继续上架？en',
      name: 'shopOfflineAreYouSureSell',
      desc: '',
      args: [],
    );
  }

  /// `已上架en`
  String get onSelling {
    return Intl.message(
      '已上架en',
      name: 'onSelling',
      desc: '',
      args: [],
    );
  }

  /// `已下架en`
  String get deSelling {
    return Intl.message(
      '已下架en',
      name: 'deSelling',
      desc: '',
      args: [],
    );
  }

  /// `买家购买后，需要您在{time}回应报价en`
  String youShouldResponseInTimeAfterBuy(Object time) {
    return Intl.message(
      '买家购买后，需要您在$time回应报价en',
      name: 'youShouldResponseInTimeAfterBuy',
      desc: '',
      args: [time],
    );
  }

  /// `上架失败en`
  String get onSellFail {
    return Intl.message(
      '上架失败en',
      name: 'onSellFail',
      desc: '',
      args: [],
    );
  }

  /// `下架失败en`
  String get deSellingFail {
    return Intl.message(
      '下架失败en',
      name: 'deSellingFail',
      desc: '',
      args: [],
    );
  }

  /// `改价确认en`
  String get modifyPriceConfirm {
    return Intl.message(
      '改价确认en',
      name: 'modifyPriceConfirm',
      desc: '',
      args: [],
    );
  }

  /// `已改价en`
  String get priceModified {
    return Intl.message(
      '已改价en',
      name: 'priceModified',
      desc: '',
      args: [],
    );
  }

  /// `改价失败en`
  String get modifyPriceFail {
    return Intl.message(
      '改价失败en',
      name: 'modifyPriceFail',
      desc: '',
      args: [],
    );
  }

  /// `开启店铺需要en`
  String get openShopNeeds {
    return Intl.message(
      '开启店铺需要en',
      name: 'openShopNeeds',
      desc: '',
      args: [],
    );
  }

  /// `公开steam 库存en`
  String get makeSteamInventoryVisible {
    return Intl.message(
      '公开steam 库存en',
      name: 'makeSteamInventoryVisible',
      desc: '',
      args: [],
    );
  }

  /// `绑定steam 交易链接en`
  String get bindSteamTradeLink {
    return Intl.message(
      '绑定steam 交易链接en',
      name: 'bindSteamTradeLink',
      desc: '',
      args: [],
    );
  }

  /// `绑定steam API KEYen`
  String get bindSteamApiKey {
    return Intl.message(
      '绑定steam API KEYen',
      name: 'bindSteamApiKey',
      desc: '',
      args: [],
    );
  }

  /// `更新后再开启店铺。en`
  String get openShopAfterUpdate {
    return Intl.message(
      '更新后再开启店铺。en',
      name: 'openShopAfterUpdate',
      desc: '',
      args: [],
    );
  }

  /// `跳过Steam设置en`
  String get skipSteamSetting {
    return Intl.message(
      '跳过Steam设置en',
      name: 'skipSteamSetting',
      desc: '',
      args: [],
    );
  }

  /// `完善Steam信息为交易的前提，可在「我的」页面下方继续设置en`
  String get tradeAfterFillSteamInfoInMyPageContinue {
    return Intl.message(
      '完善Steam信息为交易的前提，可在「我的」页面下方继续设置en',
      name: 'tradeAfterFillSteamInfoInMyPageContinue',
      desc: '',
      args: [],
    );
  }

  /// `设置库存公开成功en`
  String get openInventoryVisibleSuccess {
    return Intl.message(
      '设置库存公开成功en',
      name: 'openInventoryVisibleSuccess',
      desc: '',
      args: [],
    );
  }

  /// `获取交易链接 / API KEy 成功en`
  String get tradeLinkApiKeySuccess {
    return Intl.message(
      '获取交易链接 / API KEy 成功en',
      name: 'tradeLinkApiKeySuccess',
      desc: '',
      args: [],
    );
  }

  /// `获取交易链接 / API KEy失败en`
  String get tradeLinkApiKeyFail {
    return Intl.message(
      '获取交易链接 / API KEy失败en',
      name: 'tradeLinkApiKeyFail',
      desc: '',
      args: [],
    );
  }

  /// `设置库存公开失败en`
  String get openInventoryVisibleFail {
    return Intl.message(
      '设置库存公开失败en',
      name: 'openInventoryVisibleFail',
      desc: '',
      args: [],
    );
  }

  /// `请手动设置en`
  String get pleaseOperationManual {
    return Intl.message(
      '请手动设置en',
      name: 'pleaseOperationManual',
      desc: '',
      args: [],
    );
  }

  /// `解封日期en`
  String get openDate {
    return Intl.message(
      '解封日期en',
      name: 'openDate',
      desc: '',
      args: [],
    );
  }

  /// `前往充值en`
  String get goRecharge {
    return Intl.message(
      '前往充值en',
      name: 'goRecharge',
      desc: '',
      args: [],
    );
  }

  /// `store offline`
  String get shopOffline {
    return Intl.message(
      'store offline',
      name: 'shopOffline',
      desc: '',
      args: [],
    );
  }

  /// `继续上架en`
  String get continueOnSell {
    return Intl.message(
      '继续上架en',
      name: 'continueOnSell',
      desc: '',
      args: [],
    );
  }

  /// `登录或注册即表示您同意en`
  String get agreementTips {
    return Intl.message(
      '登录或注册即表示您同意en',
      name: 'agreementTips',
      desc: '',
      args: [],
    );
  }

  /// `and`
  String get and {
    return Intl.message(
      'and',
      name: 'and',
      desc: '',
      args: [],
    );
  }

  /// `包括en`
  String get include {
    return Intl.message(
      '包括en',
      name: 'include',
      desc: '',
      args: [],
    );
  }

  /// `求购详情en`
  String get purchaseDetails {
    return Intl.message(
      '求购详情en',
      name: 'purchaseDetails',
      desc: '',
      args: [],
    );
  }

  /// `支付超时en`
  String get payTimeout {
    return Intl.message(
      '支付超时en',
      name: 'payTimeout',
      desc: '',
      args: [],
    );
  }

  /// `发起报价超时en`
  String get sendTradeOfferTimeout {
    return Intl.message(
      '发起报价超时en',
      name: 'sendTradeOfferTimeout',
      desc: '',
      args: [],
    );
  }

  /// `steam账号无法交易en`
  String get steamAccountError {
    return Intl.message(
      'steam账号无法交易en',
      name: 'steamAccountError',
      desc: '',
      args: [],
    );
  }

  /// `steam 交易链接失效en`
  String get steamTradeUrlError {
    return Intl.message(
      'steam 交易链接失效en',
      name: 'steamTradeUrlError',
      desc: '',
      args: [],
    );
  }

  /// `steam api key 失效en`
  String get steamApiKeyError {
    return Intl.message(
      'steam api key 失效en',
      name: 'steamApiKeyError',
      desc: '',
      args: [],
    );
  }

  /// `steam饰品不存在en`
  String get steamInventoryNotExists {
    return Intl.message(
      'steam饰品不存在en',
      name: 'steamInventoryNotExists',
      desc: '',
      args: [],
    );
  }

  /// `steam库存未公开en`
  String get steamInventoryPrivate {
    return Intl.message(
      'steam库存未公开en',
      name: 'steamInventoryPrivate',
      desc: '',
      args: [],
    );
  }

  /// `卖家取消报价en`
  String get sellerCancelTrade {
    return Intl.message(
      '卖家取消报价en',
      name: 'sellerCancelTrade',
      desc: '',
      args: [],
    );
  }

  /// `买家取消报价en`
  String get buyerCancelTrade {
    return Intl.message(
      '买家取消报价en',
      name: 'buyerCancelTrade',
      desc: '',
      args: [],
    );
  }

  /// `卖家发货超时en`
  String get sellerShipTimeout {
    return Intl.message(
      '卖家发货超时en',
      name: 'sellerShipTimeout',
      desc: '',
      args: [],
    );
  }

  /// `交易异常en`
  String get tradeError {
    return Intl.message(
      '交易异常en',
      name: 'tradeError',
      desc: '',
      args: [],
    );
  }

  /// `买家报价超时en`
  String get buyerSendOfferTimeout {
    return Intl.message(
      '买家报价超时en',
      name: 'buyerSendOfferTimeout',
      desc: '',
      args: [],
    );
  }

  /// `买家发送报价失败en`
  String get buyerSendOfferFailed {
    return Intl.message(
      '买家发送报价失败en',
      name: 'buyerSendOfferFailed',
      desc: '',
      args: [],
    );
  }

  /// `买家收货超时en`
  String get buyerReceiveTimeout {
    return Intl.message(
      '买家收货超时en',
      name: 'buyerReceiveTimeout',
      desc: '',
      args: [],
    );
  }

  /// `买家账号异常en`
  String get buyerAccountError {
    return Intl.message(
      '买家账号异常en',
      name: 'buyerAccountError',
      desc: '',
      args: [],
    );
  }

  /// `卖家账号异常en`
  String get sellerAccountError {
    return Intl.message(
      '卖家账号异常en',
      name: 'sellerAccountError',
      desc: '',
      args: [],
    );
  }

  /// `布章en`
  String get clothChapter {
    return Intl.message(
      '布章en',
      name: 'clothChapter',
      desc: '',
      args: [],
    );
  }

  /// `充值须知en`
  String get rechargeNote {
    return Intl.message(
      '充值须知en',
      name: 'rechargeNote',
      desc: '',
      args: [],
    );
  }

  /// `1.充值余额为不可提现余额，只能用于饰品购买和求购，不可用于提现。en`
  String get rechargeNote1 {
    return Intl.message(
      '1.充值余额为不可提现余额，只能用于饰品购买和求购，不可用于提现。en',
      name: 'rechargeNote1',
      desc: '',
      args: [],
    );
  }

  /// `2.充值额度为 {min}~{max}en`
  String rechargeNote2(Object min, Object max) {
    return Intl.message(
      '2.充值额度为 $min~${max}en',
      name: 'rechargeNote2',
      desc: '',
      args: [min, max],
    );
  }

  /// `3.充值退款将收取充值金额的1%作为退款服务费。en`
  String get rechargeNote3 {
    return Intl.message(
      '3.充值退款将收取充值金额的1%作为退款服务费。en',
      name: 'rechargeNote3',
      desc: '',
      args: [],
    );
  }

  /// `money to withdraw`
  String get withdrawAmount {
    return Intl.message(
      'money to withdraw',
      name: 'withdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `please type in money to withdraw`
  String get pleaseInputWithdrawAmount {
    return Intl.message(
      'please type in money to withdraw',
      name: 'pleaseInputWithdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `account to receive`
  String get withdrawIncomeAccount {
    return Intl.message(
      'account to receive',
      name: 'withdrawIncomeAccount',
      desc: '',
      args: [],
    );
  }

  /// `Service fee`
  String get serviceFee {
    return Intl.message(
      'Service fee',
      name: 'serviceFee',
      desc: '',
      args: [],
    );
  }

  /// `Check withdraw history`
  String get showWithdrawLog {
    return Intl.message(
      'Check withdraw history',
      name: 'showWithdrawLog',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw notice`
  String get withdrawNote {
    return Intl.message(
      'Withdraw notice',
      name: 'withdrawNote',
      desc: '',
      args: [],
    );
  }

  /// `1. Withdrawal limit {min}~{max}, withdrawal rate {rate}% minimum  {min_fee}, rounded up;`
  String withdrawNote1(Object min, Object max, Object rate, Object min_fee) {
    return Intl.message(
      '1. Withdrawal limit $min~$max, withdrawal rate $rate% minimum  $min_fee, rounded up;',
      name: 'withdrawNote1',
      desc: '',
      args: [min, max, rate, min_fee],
    );
  }

  /// `2. The maximum number of withdrawals in a single day is {count} times, and the account will be received within {day} days after the withdrawal;`
  String withdrawNote2(Object count, Object day) {
    return Intl.message(
      '2. The maximum number of withdrawals in a single day is $count times, and the account will be received within $day days after the withdrawal;',
      name: 'withdrawNote2',
      desc: '',
      args: [count, day],
    );
  }

  /// `Withdraw history`
  String get withdrawLog {
    return Intl.message(
      'Withdraw history',
      name: 'withdrawLog',
      desc: '',
      args: [],
    );
  }

  /// `Recharge history`
  String get rechargeLog {
    return Intl.message(
      'Recharge history',
      name: 'rechargeLog',
      desc: '',
      args: [],
    );
  }

  /// `processing`
  String get processing {
    return Intl.message(
      'processing',
      name: 'processing',
      desc: '',
      args: [],
    );
  }

  /// `resolving`
  String get decoding2D3D {
    return Intl.message(
      'resolving',
      name: 'decoding2D3D',
      desc: '',
      args: [],
    );
  }

  /// `ordinary`
  String get ordinary {
    return Intl.message(
      'ordinary',
      name: 'ordinary',
      desc: '',
      args: [],
    );
  }

  /// `anniversary`
  String get anniversary {
    return Intl.message(
      'anniversary',
      name: 'anniversary',
      desc: '',
      args: [],
    );
  }

  /// `Apple Pay`
  String get applePay {
    return Intl.message(
      'Apple Pay',
      name: 'applePay',
      desc: '',
      args: [],
    );
  }

  /// `Pay Solution`
  String get paySolution {
    return Intl.message(
      'Pay Solution',
      name: 'paySolution',
      desc: '',
      args: [],
    );
  }

  /// `Please fill in your information`
  String get pleaseFillYourInfos {
    return Intl.message(
      'Please fill in your information',
      name: 'pleaseFillYourInfos',
      desc: '',
      args: [],
    );
  }

  /// `Fill Now`
  String get fillInfo {
    return Intl.message(
      'Fill Now',
      name: 'fillInfo',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for the seller to respond to the offer`
  String get waitingSellerResponseOffer {
    return Intl.message(
      'Waiting for the seller to respond to the offer',
      name: 'waitingSellerResponseOffer',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for seller's offer en`
  String get waitingSellerOffer {
    return Intl.message(
      'Waiting for seller\'s offer en',
      name: 'waitingSellerOffer',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for your response to the offer`
  String get waitingYouResponseOffer {
    return Intl.message(
      'Waiting for your response to the offer',
      name: 'waitingYouResponseOffer',
      desc: '',
      args: [],
    );
  }

  /// `Response Offer`
  String get responseOffer {
    return Intl.message(
      'Response Offer',
      name: 'responseOffer',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for you to confirm the token`
  String get waitingYouConfirmToken {
    return Intl.message(
      'Waiting for you to confirm the token',
      name: 'waitingYouConfirmToken',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your token now`
  String get confirmToken {
    return Intl.message(
      'Please confirm your token now',
      name: 'confirmToken',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for the buyer to respond to the offer`
  String get waitingBuyerResponseOffer {
    return Intl.message(
      'Waiting for the buyer to respond to the offer',
      name: 'waitingBuyerResponseOffer',
      desc: '',
      args: [],
    );
  }

  /// `go to set`
  String get goToSet {
    return Intl.message(
      'go to set',
      name: 'goToSet',
      desc: '',
      args: [],
    );
  }

  /// `network error`
  String get networkError {
    return Intl.message(
      'network error',
      name: 'networkError',
      desc: '',
      args: [],
    );
  }

  /// `Connect to server timeout`
  String get connectServerTimeout {
    return Intl.message(
      'Connect to server timeout',
      name: 'connectServerTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Server no response`
  String get serverNoResponse {
    return Intl.message(
      'Server no response',
      name: 'serverNoResponse',
      desc: '',
      args: [],
    );
  }

  /// `Request cancelled`
  String get requestCancelled {
    return Intl.message(
      'Request cancelled',
      name: 'requestCancelled',
      desc: '',
      args: [],
    );
  }

  /// `hour`
  String get hour {
    return Intl.message(
      'hour',
      name: 'hour',
      desc: '',
      args: [],
    );
  }

  /// `立即登录`
  String get loginAtOnce {
    return Intl.message(
      '立即登录',
      name: 'loginAtOnce',
      desc: '',
      args: [],
    );
  }

  /// `登录CS2GO，可查看更多`
  String get loginLookMoreRemind {
    return Intl.message(
      '登录CS2GO，可查看更多',
      name: 'loginLookMoreRemind',
      desc: '',
      args: [],
    );
  }

  /// `(Please take a screenshot for paying. The validity period is 15 minutes.)`
  String get promptPayTip {
    return Intl.message(
      '(Please take a screenshot for paying. The validity period is 15 minutes.)',
      name: 'promptPayTip',
      desc: '',
      args: [],
    );
  }

  /// `what is`
  String get whatIs {
    return Intl.message(
      'what is',
      name: 'whatIs',
      desc: '',
      args: [],
    );
  }

  /// `支付剩余时间`
  String get leftTimeToPay {
    return Intl.message(
      '支付剩余时间',
      name: 'leftTimeToPay',
      desc: '',
      args: [],
    );
  }

  /// `总支付`
  String get totalToPay {
    return Intl.message(
      '总支付',
      name: 'totalToPay',
      desc: '',
      args: [],
    );
  }

  /// `（活动期间，暂免手续费）`
  String get noFeeInPromotionPeriod {
    return Intl.message(
      '（活动期间，暂免手续费）',
      name: 'noFeeInPromotionPeriod',
      desc: '',
      args: [],
    );
  }

  /// `请前往「我的钱包」查看`
  String get pleaseGotoWalletCheck {
    return Intl.message(
      '请前往「我的钱包」查看',
      name: 'pleaseGotoWalletCheck',
      desc: '',
      args: [],
    );
  }

  /// `最多可提现`
  String get maxWithdraw {
    return Intl.message(
      '最多可提现',
      name: 'maxWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `银行卡`
  String get bankCard {
    return Intl.message(
      '银行卡',
      name: 'bankCard',
      desc: '',
      args: [],
    );
  }

  /// `敬请期待`
  String get pleaseWaitForComing {
    return Intl.message(
      '敬请期待',
      name: 'pleaseWaitForComing',
      desc: '',
      args: [],
    );
  }

  /// `请添加`
  String get pleaseAdd {
    return Intl.message(
      '请添加',
      name: 'pleaseAdd',
      desc: '',
      args: [],
    );
  }

  /// `3. For large withdrawals, please`
  String get withdrawNote3 {
    return Intl.message(
      '3. For large withdrawals, please',
      name: 'withdrawNote3',
      desc: '',
      args: [],
    );
  }

  /// `联系客服`
  String get contactCustomerService {
    return Intl.message(
      '联系客服',
      name: 'contactCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `添加`
  String get add {
    return Intl.message(
      '添加',
      name: 'add',
      desc: '',
      args: [],
    );
  }

  /// `请绑定持卡人本人的银行卡`
  String get pleaseBindOwnerBankCard {
    return Intl.message(
      '请绑定持卡人本人的银行卡',
      name: 'pleaseBindOwnerBankCard',
      desc: '',
      args: [],
    );
  }

  /// `姓名`
  String get personName {
    return Intl.message(
      '姓名',
      name: 'personName',
      desc: '',
      args: [],
    );
  }

  /// `请输入您的{object}`
  String pleaseInputYour(Object object) {
    return Intl.message(
      '请输入您的$object',
      name: 'pleaseInputYour',
      desc: '',
      args: [object],
    );
  }

  /// `银行卡号`
  String get bankCardNumber {
    return Intl.message(
      '银行卡号',
      name: 'bankCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `请输入{length}位银行卡号`
  String pleaseInputBankCardNumberWithLength(Object length) {
    return Intl.message(
      '请输入$length位银行卡号',
      name: 'pleaseInputBankCardNumberWithLength',
      desc: '',
      args: [length],
    );
  }

  /// `已提交，预计{days}日内到账`
  String submittedAndWillTransferredAfterDays(Object days) {
    return Intl.message(
      '已提交，预计$days日内到账',
      name: 'submittedAndWillTransferredAfterDays',
      desc: '',
      args: [days],
    );
  }

  /// `卖家将在 12 小时内发起报价，您需要在卖家发起报价后 12 小时内确认收货，请留意消息通知。en`
  String get dqfBuySuccessMessage {
    return Intl.message(
      '卖家将在 12 小时内发起报价，您需要在卖家发起报价后 12 小时内确认收货，请留意消息通知。en',
      name: 'dqfBuySuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `福利大放送!!`
  String get webSendWelfare {
    return Intl.message(
      '福利大放送!!',
      name: 'webSendWelfare',
      desc: '',
      args: [],
    );
  }

  /// `中奖记录`
  String get webAwardRecord {
    return Intl.message(
      '中奖记录',
      name: 'webAwardRecord',
      desc: '',
      args: [],
    );
  }

  /// `抽奖`
  String get webLottery {
    return Intl.message(
      '抽奖',
      name: 'webLottery',
      desc: '',
      args: [],
    );
  }

  /// `邀请好友，获取抽奖机会`
  String get webInviteFriendGetLotteryTime {
    return Intl.message(
      '邀请好友，获取抽奖机会',
      name: 'webInviteFriendGetLotteryTime',
      desc: '',
      args: [],
    );
  }

  /// `谢谢惠顾`
  String get webThankYouForYourPatronage {
    return Intl.message(
      '谢谢惠顾',
      name: 'webThankYouForYourPatronage',
      desc: '',
      args: [],
    );
  }

  /// `剩余次数`
  String get webLotteryTimes {
    return Intl.message(
      '剩余次数',
      name: 'webLotteryTimes',
      desc: '',
      args: [],
    );
  }

  /// `您已累计获取 {number} 次抽奖机会`
  String webYourTotalLotteryTimes(Object number) {
    return Intl.message(
      '您已累计获取 $number 次抽奖机会',
      name: 'webYourTotalLotteryTimes',
      desc: '',
      args: [number],
    );
  }

  /// `填写邀请码 您和您的朋友各获得一次邀请机会`
  String get webInputInviteCodeGetOneTime {
    return Intl.message(
      '填写邀请码 您和您的朋友各获得一次邀请机会',
      name: 'webInputInviteCodeGetOneTime',
      desc: '',
      args: [],
    );
  }

  /// `绑定`
  String get webBind {
    return Intl.message(
      '绑定',
      name: 'webBind',
      desc: '',
      args: [],
    );
  }

  /// `活动规则`
  String get webActivityRules {
    return Intl.message(
      '活动规则',
      name: 'webActivityRules',
      desc: '',
      args: [],
    );
  }

  /// `立即领取`
  String get webGetItNow {
    return Intl.message(
      '立即领取',
      name: 'webGetItNow',
      desc: '',
      args: [],
    );
  }

  /// `领取失败`
  String get webReceiveFailed {
    return Intl.message(
      '领取失败',
      name: 'webReceiveFailed',
      desc: '',
      args: [],
    );
  }

  /// `领取成功`
  String get webReceiveSuccess {
    return Intl.message(
      '领取成功',
      name: 'webReceiveSuccess',
      desc: '',
      args: [],
    );
  }

  /// `充值`
  String get webRecharge {
    return Intl.message(
      '充值',
      name: 'webRecharge',
      desc: '',
      args: [],
    );
  }

  /// `正在发送报价，请您注意查收`
  String get webSendOfferPayAttentionToCheck {
    return Intl.message(
      '正在发送报价，请您注意查收',
      name: 'webSendOfferPayAttentionToCheck',
      desc: '',
      args: [],
    );
  }

  /// `运气真好！`
  String get webGoodLuck {
    return Intl.message(
      '运气真好！',
      name: 'webGoodLuck',
      desc: '',
      args: [],
    );
  }

  /// `立即前往`
  String get webGoNow {
    return Intl.message(
      '立即前往',
      name: 'webGoNow',
      desc: '',
      args: [],
    );
  }

  /// `您的Steam信息不完整，无法领取，请前往补全`
  String get webSteamMsgDefectUnableToCollect {
    return Intl.message(
      '您的Steam信息不完整，无法领取，请前往补全',
      name: 'webSteamMsgDefectUnableToCollect',
      desc: '',
      args: [],
    );
  }

  /// `Steam信息不完整`
  String get webSteamMsgDefect {
    return Intl.message(
      'Steam信息不完整',
      name: 'webSteamMsgDefect',
      desc: '',
      args: [],
    );
  }

  /// `请输入邀请码`
  String get webPleaseInputInviteCode {
    return Intl.message(
      '请输入邀请码',
      name: 'webPleaseInputInviteCode',
      desc: '',
      args: [],
    );
  }

  /// `Use new bank card to withdraw`
  String get useNewBankCardToWithdraw {
    return Intl.message(
      'Use new bank card to withdraw',
      name: 'useNewBankCardToWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Confirm withdraw`
  String get confirmToWithdraw {
    return Intl.message(
      'Confirm withdraw',
      name: 'confirmToWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `bank agent`
  String get bankAgent {
    return Intl.message(
      'bank agent',
      name: 'bankAgent',
      desc: '',
      args: [],
    );
  }

  /// `Please select bank agent`
  String get pleaseSelectBankAgent {
    return Intl.message(
      'Please select bank agent',
      name: 'pleaseSelectBankAgent',
      desc: '',
      args: [],
    );
  }

  /// `卖CSGO皮肤就上CS2GO，手续费全世界最低`
  String get webSellOnCS2GOMinimumHandlingCharge {
    return Intl.message(
      '卖CSGO皮肤就上CS2GO，手续费全世界最低',
      name: 'webSellOnCS2GOMinimumHandlingCharge',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get webClose {
    return Intl.message(
      'Close',
      name: 'webClose',
      desc: '',
      args: [],
    );
  }

  /// `明天再来吧，每日1次哟`
  String get webComeBackTomorrowGetOnceTime {
    return Intl.message(
      '明天再来吧，每日1次哟',
      name: 'webComeBackTomorrowGetOnceTime',
      desc: '',
      args: [],
    );
  }

  /// `邀请好友`
  String get webInviteFriend {
    return Intl.message(
      '邀请好友',
      name: 'webInviteFriend',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get webOk {
    return Intl.message(
      'OK',
      name: 'webOk',
      desc: '',
      args: [],
    );
  }

  /// `恭喜您！获得武器名称`
  String get webCongratulationsOnGetting {
    return Intl.message(
      '恭喜您！获得武器名称',
      name: 'webCongratulationsOnGetting',
      desc: '',
      args: [],
    );
  }

  /// `1.每日每人可获得一次抽奖机会`
  String get webActivityLotteryRulesFirst {
    return Intl.message(
      '1.每日每人可获得一次抽奖机会',
      name: 'webActivityLotteryRulesFirst',
      desc: '',
      args: [],
    );
  }

  /// `2.绑定他人邀请码可获得一次抽奖机会`
  String get webActivityLotteryRulesSecond {
    return Intl.message(
      '2.绑定他人邀请码可获得一次抽奖机会',
      name: 'webActivityLotteryRulesSecond',
      desc: '',
      args: [],
    );
  }

  /// `3.每邀请一个用户额外获得一次抽奖机会`
  String get webActivityLotteryRulesThird {
    return Intl.message(
      '3.每邀请一个用户额外获得一次抽奖机会',
      name: 'webActivityLotteryRulesThird',
      desc: '',
      args: [],
    );
  }

  /// `4.中奖的奖品仅在活动期间内有效`
  String get webActivityLotteryRulesFourth {
    return Intl.message(
      '4.中奖的奖品仅在活动期间内有效',
      name: 'webActivityLotteryRulesFourth',
      desc: '',
      args: [],
    );
  }

  /// `5.本次活动最终解释权归CS2GO所有`
  String get webActivityLotteryRulesFifth {
    return Intl.message(
      '5.本次活动最终解释权归CS2GO所有',
      name: 'webActivityLotteryRulesFifth',
      desc: '',
      args: [],
    );
  }

  /// `Submit failed, please retry or contact customer service.`
  String get submitFailedPleaseRetryOrContactCS {
    return Intl.message(
      'Submit failed, please retry or contact customer service.',
      name: 'submitFailedPleaseRetryOrContactCS',
      desc: '',
      args: [],
    );
  }

  /// `下拉刷新`
  String get webPullingText {
    return Intl.message(
      '下拉刷新',
      name: 'webPullingText',
      desc: '',
      args: [],
    );
  }

  /// `松开开始刷新数据`
  String get webLoosingText {
    return Intl.message(
      '松开开始刷新数据',
      name: 'webLoosingText',
      desc: '',
      args: [],
    );
  }

  /// `加载中…`
  String get webLoadingText {
    return Intl.message(
      '加载中…',
      name: 'webLoadingText',
      desc: '',
      args: [],
    );
  }

  /// `刷新成功`
  String get webSuccessText {
    return Intl.message(
      '刷新成功',
      name: 'webSuccessText',
      desc: '',
      args: [],
    );
  }

  /// `没有更多数据了`
  String get webFinishedText {
    return Intl.message(
      '没有更多数据了',
      name: 'webFinishedText',
      desc: '',
      args: [],
    );
  }

  /// `等待发放`
  String get webPrizeWaitProvide {
    return Intl.message(
      '等待发放',
      name: 'webPrizeWaitProvide',
      desc: '',
      args: [],
    );
  }

  /// `发放中`
  String get webPrizeProviding {
    return Intl.message(
      '发放中',
      name: 'webPrizeProviding',
      desc: '',
      args: [],
    );
  }

  /// `次数已用尽`
  String get webLotteryNoMoreTimes {
    return Intl.message(
      '次数已用尽',
      name: 'webLotteryNoMoreTimes',
      desc: '',
      args: [],
    );
  }

  /// `加载失败`
  String get webLoadErrorText {
    return Intl.message(
      '加载失败',
      name: 'webLoadErrorText',
      desc: '',
      args: [],
    );
  }

  /// `分享领取`
  String get webGetItByShare {
    return Intl.message(
      '分享领取',
      name: 'webGetItByShare',
      desc: '',
      args: [],
    );
  }

  /// `前往充值`
  String get webGoRecharge {
    return Intl.message(
      '前往充值',
      name: 'webGoRecharge',
      desc: '',
      args: [],
    );
  }

  /// `累计充值＞฿10 即可领取`
  String get webGetItByCumulativeRechargeTen {
    return Intl.message(
      '累计充值＞฿10 即可领取',
      name: 'webGetItByCumulativeRechargeTen',
      desc: '',
      args: [],
    );
  }

  /// `快把这个好消息分享给朋友吧`
  String get webShareGoodNewsToFriend {
    return Intl.message(
      '快把这个好消息分享给朋友吧',
      name: 'webShareGoodNewsToFriend',
      desc: '',
      args: [],
    );
  }

  /// `下载CS2GO，立刻抽取免费奖品`
  String get webDownloadLotteryPrizeAtNow {
    return Intl.message(
      '下载CS2GO，立刻抽取免费奖品',
      name: 'webDownloadLotteryPrizeAtNow',
      desc: '',
      args: [],
    );
  }

  /// `您朋友的邀请码：{code}`
  String webYourFriendInviteCode(Object code) {
    return Intl.message(
      '您朋友的邀请码：$code',
      name: 'webYourFriendInviteCode',
      desc: '',
      args: [code],
    );
  }

  /// `登录后填写邀请码，您和您的朋友抽奖次数+1`
  String get webLoginAndInputInviteCodeAddOnce {
    return Intl.message(
      '登录后填写邀请码，您和您的朋友抽奖次数+1',
      name: 'webLoginAndInputInviteCodeAddOnce',
      desc: '',
      args: [],
    );
  }

  /// `复制`
  String get webCopy {
    return Intl.message(
      '复制',
      name: 'webCopy',
      desc: '',
      args: [],
    );
  }

  /// `复制成功`
  String get webCopySuccess {
    return Intl.message(
      '复制成功',
      name: 'webCopySuccess',
      desc: '',
      args: [],
    );
  }

  /// `复制失败`
  String get webCopyFail {
    return Intl.message(
      '复制失败',
      name: 'webCopyFail',
      desc: '',
      args: [],
    );
  }

  /// `change`
  String get modify {
    return Intl.message(
      'change',
      name: 'modify',
      desc: '',
      args: [],
    );
  }

  /// `请登录`
  String get webPleaseLogin {
    return Intl.message(
      '请登录',
      name: 'webPleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `前往库存`
  String get goToInventory {
    return Intl.message(
      '前往库存',
      name: 'goToInventory',
      desc: '',
      args: [],
    );
  }

  /// `您已充值`
  String get webYouHavRecharge {
    return Intl.message(
      '您已充值',
      name: 'webYouHavRecharge',
      desc: '',
      args: [],
    );
  }

  /// `三选一`
  String get webSelectOneFromThree {
    return Intl.message(
      '三选一',
      name: 'webSelectOneFromThree',
      desc: '',
      args: [],
    );
  }

  /// `领取`
  String get webReceive {
    return Intl.message(
      '领取',
      name: 'webReceive',
      desc: '',
      args: [],
    );
  }

  /// `已领取`
  String get webHadReceive {
    return Intl.message(
      '已领取',
      name: 'webHadReceive',
      desc: '',
      args: [],
    );
  }

  /// `选择`
  String get webSelect {
    return Intl.message(
      '选择',
      name: 'webSelect',
      desc: '',
      args: [],
    );
  }

  /// `已选择`
  String get webHadSelect {
    return Intl.message(
      '已选择',
      name: 'webHadSelect',
      desc: '',
      args: [],
    );
  }

  /// `CSGO皮肤免费抽奖`
  String get webActivityFreeLottery {
    return Intl.message(
      'CSGO皮肤免费抽奖',
      name: 'webActivityFreeLottery',
      desc: '',
      args: [],
    );
  }

  /// `累计充值奖`
  String get webActivityCumulativeRecharge {
    return Intl.message(
      '累计充值奖',
      name: 'webActivityCumulativeRecharge',
      desc: '',
      args: [],
    );
  }

  /// `操作失败，是否再次尝试`
  String get failedPleaseTryOrNot {
    return Intl.message(
      '操作失败，是否再次尝试',
      name: 'failedPleaseTryOrNot',
      desc: '',
      args: [],
    );
  }

  /// `该订单无需操作，请确认状态`
  String get pleaseCheckOrderStatus {
    return Intl.message(
      '该订单无需操作，请确认状态',
      name: 'pleaseCheckOrderStatus',
      desc: '',
      args: [],
    );
  }

  /// `请前往Steam令牌确认`
  String get pleaseConfirmToken {
    return Intl.message(
      '请前往Steam令牌确认',
      name: 'pleaseConfirmToken',
      desc: '',
      args: [],
    );
  }

  /// `饰品已售出`
  String get marketItemNotExist {
    return Intl.message(
      '饰品已售出',
      name: 'marketItemNotExist',
      desc: '',
      args: [],
    );
  }

  /// `解析en`
  String get parsingToPrepare {
    return Intl.message(
      '解析en',
      name: 'parsingToPrepare',
      desc: '',
      args: [],
    );
  }

  /// `解析中en`
  String get parsingOngoing {
    return Intl.message(
      '解析中en',
      name: 'parsingOngoing',
      desc: '',
      args: [],
    );
  }

  /// `检视图请求已发起，请耐心等待en`
  String get waitAMoment {
    return Intl.message(
      '检视图请求已发起，请耐心等待en',
      name: 'waitAMoment',
      desc: '',
      args: [],
    );
  }

  /// `已复制网址到粘贴板en`
  String get shareActiveLink {
    return Intl.message(
      '已复制网址到粘贴板en',
      name: 'shareActiveLink',
      desc: '',
      args: [],
    );
  }

  /// `取消en`
  String get cancel {
    return Intl.message(
      '取消en',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `查看Steam市场`
  String get goSteam {
    return Intl.message(
      '查看Steam市场',
      name: 'goSteam',
      desc: '',
      args: [],
    );
  }

  /// `帮助`
  String get help {
    return Intl.message(
      '帮助',
      name: 'help',
      desc: '',
      args: [],
    );
  }

  /// `Steam 市场`
  String get steamMarket {
    return Intl.message(
      'Steam 市场',
      name: 'steamMarket',
      desc: '',
      args: [],
    );
  }

  /// `预计到账`
  String get estimatedWithdraw {
    return Intl.message(
      '预计到账',
      name: 'estimatedWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `保存成功`
  String get saveSuccess {
    return Intl.message(
      '保存成功',
      name: 'saveSuccess',
      desc: '',
      args: [],
    );
  }

  /// `保存失败`
  String get saveFailed {
    return Intl.message(
      '保存失败',
      name: 'saveFailed',
      desc: '',
      args: [],
    );
  }

  /// `图片加载失败...`
  String get imageLoadingFailed {
    return Intl.message(
      '图片加载失败...',
      name: 'imageLoadingFailed',
      desc: '',
      args: [],
    );
  }

  /// `页面加载出错，是否重试？en`
  String get pageErrorRetryOrNot {
    return Intl.message(
      '页面加载出错，是否重试？en',
      name: 'pageErrorRetryOrNot',
      desc: '',
      args: [],
    );
  }

  /// `可提现余额不在范围内`
  String get cashBalanceOutRange {
    return Intl.message(
      '可提现余额不在范围内',
      name: 'cashBalanceOutRange',
      desc: '',
      args: [],
    );
  }

  /// `当日提现次数已达上限`
  String get tooManyWithdraw {
    return Intl.message(
      '当日提现次数已达上限',
      name: 'tooManyWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `contract damage`
  String get contractDamage {
    return Intl.message(
      'contract damage',
      name: 'contractDamage',
      desc: '',
      args: [],
    );
  }

  /// `refund`
  String get refund {
    return Intl.message(
      'refund',
      name: 'refund',
      desc: '',
      args: [],
    );
  }

  /// `award`
  String get award {
    return Intl.message(
      'award',
      name: 'award',
      desc: '',
      args: [],
    );
  }

  /// `请重新购买`
  String get pleaseReTryBuy {
    return Intl.message(
      '请重新购买',
      name: 'pleaseReTryBuy',
      desc: '',
      args: [],
    );
  }

  /// `等待您支付`
  String get waitingToPay {
    return Intl.message(
      '等待您支付',
      name: 'waitingToPay',
      desc: '',
      args: [],
    );
  }

  /// `等待获取付款码`
  String get waitingForPayCode {
    return Intl.message(
      '等待获取付款码',
      name: 'waitingForPayCode',
      desc: '',
      args: [],
    );
  }

  /// `报价发送失败，是否重试？th`
  String get sendTradeOfferFailedRetryOrNot {
    return Intl.message(
      '报价发送失败，是否重试？th',
      name: 'sendTradeOfferFailedRetryOrNot',
      desc: '',
      args: [],
    );
  }

  /// `立即下载`
  String get webDownloadNow {
    return Intl.message(
      '立即下载',
      name: 'webDownloadNow',
      desc: '',
      args: [],
    );
  }

  /// `扫码下载`
  String get webDownloadApp {
    return Intl.message(
      '扫码下载',
      name: 'webDownloadApp',
      desc: '',
      args: [],
    );
  }

  /// `磨损`
  String get abrasion {
    return Intl.message(
      '磨损',
      name: 'abrasion',
      desc: '',
      args: [],
    );
  }

  /// `图案模板`
  String get paintSeed {
    return Intl.message(
      '图案模板',
      name: 'paintSeed',
      desc: '',
      args: [],
    );
  }

  /// `皮肤编号`
  String get skinNumber {
    return Intl.message(
      '皮肤编号',
      name: 'skinNumber',
      desc: '',
      args: [],
    );
  }

  /// `您支付成功后，卖家12小时内发货，您需要在12小时内收货en`
  String get buyDqfPaymentNotice {
    return Intl.message(
      '您支付成功后，卖家12小时内发货，您需要在12小时内收货en',
      name: 'buyDqfPaymentNotice',
      desc: '',
      args: [],
    );
  }

  /// `获取交易链接成功en`
  String get getTradeOfferLinkSuccess {
    return Intl.message(
      '获取交易链接成功en',
      name: 'getTradeOfferLinkSuccess',
      desc: '',
      args: [],
    );
  }

  /// `获取交易链接失败en`
  String get getTradeOfferLinkFail {
    return Intl.message(
      '获取交易链接失败en',
      name: 'getTradeOfferLinkFail',
      desc: '',
      args: [],
    );
  }

  /// `获取 API KEY 成功en`
  String get getApiKeySuccess {
    return Intl.message(
      '获取 API KEY 成功en',
      name: 'getApiKeySuccess',
      desc: '',
      args: [],
    );
  }

  /// `获取 API KEY 失败en`
  String get getApiKeyFail {
    return Intl.message(
      '获取 API KEY 失败en',
      name: 'getApiKeyFail',
      desc: '',
      args: [],
    );
  }

  /// `收藏成功`
  String get webCollectionSuccess {
    return Intl.message(
      '收藏成功',
      name: 'webCollectionSuccess',
      desc: '',
      args: [],
    );
  }

  /// `取消收藏成功`
  String get webCancelCollection {
    return Intl.message(
      '取消收藏成功',
      name: 'webCancelCollection',
      desc: '',
      args: [],
    );
  }

  /// `关注成功`
  String get webFocusSuccess {
    return Intl.message(
      '关注成功',
      name: 'webFocusSuccess',
      desc: '',
      args: [],
    );
  }

  /// `取消关注成功`
  String get webCancelFocus {
    return Intl.message(
      '取消关注成功',
      name: 'webCancelFocus',
      desc: '',
      args: [],
    );
  }

  /// `上架饰品请先完善以下信息en`
  String get pleaseFillNextInfoBeforeSell {
    return Intl.message(
      '上架饰品请先完善以下信息en',
      name: 'pleaseFillNextInfoBeforeSell',
      desc: '',
      args: [],
    );
  }

  /// `Steam 信息未公开`
  String get steamInfoNoPublic {
    return Intl.message(
      'Steam 信息未公开',
      name: 'steamInfoNoPublic',
      desc: '',
      args: [],
    );
  }

  /// `你的Steam 信息未公开，请及时更新公开设置，避免交易失败`
  String get steamInfoNoPublicDescribe {
    return Intl.message(
      '你的Steam 信息未公开，请及时更新公开设置，避免交易失败',
      name: 'steamInfoNoPublicDescribe',
      desc: '',
      args: [],
    );
  }

  /// `你的API KEY已失效，请及时更新 API KEY，避免交易失败`
  String get steamApiKeyErrorDescribe {
    return Intl.message(
      '你的API KEY已失效，请及时更新 API KEY，避免交易失败',
      name: 'steamApiKeyErrorDescribe',
      desc: '',
      args: [],
    );
  }

  /// `你的交易链接已失效，请及时更新交易链接，避免交易失败`
  String get steamTradeUrlErrorDescribe {
    return Intl.message(
      '你的交易链接已失效，请及时更新交易链接，避免交易失败',
      name: 'steamTradeUrlErrorDescribe',
      desc: '',
      args: [],
    );
  }

  /// `报价待发送`
  String get tradeOfferWaitSend {
    return Intl.message(
      '报价待发送',
      name: 'tradeOfferWaitSend',
      desc: '',
      args: [],
    );
  }

  /// `当前有购买报价待发送，是否发起报价？`
  String get tradeOfferWaitSendDescribe {
    return Intl.message(
      '当前有购买报价待发送，是否发起报价？',
      name: 'tradeOfferWaitSendDescribe',
      desc: '',
      args: [],
    );
  }

  /// `您的Steam账号无法交易`
  String get steamAccountNotTrade {
    return Intl.message(
      '您的Steam账号无法交易',
      name: 'steamAccountNotTrade',
      desc: '',
      args: [],
    );
  }

  /// `您的Steam账号无法交易，点击查看详情`
  String get steamAccountNotTradeDesc {
    return Intl.message(
      '您的Steam账号无法交易，点击查看详情',
      name: 'steamAccountNotTradeDesc',
      desc: '',
      args: [],
    );
  }

  /// `前往查看`
  String get goToLook {
    return Intl.message(
      '前往查看',
      name: 'goToLook',
      desc: '',
      args: [],
    );
  }

  /// `您购买的物品，需要处理报价`
  String get needBuyOrderHandle {
    return Intl.message(
      '您购买的物品，需要处理报价',
      name: 'needBuyOrderHandle',
      desc: '',
      args: [],
    );
  }

  /// `您出售的物品，需要处理报价`
  String get needSellOrderHandle {
    return Intl.message(
      '您出售的物品，需要处理报价',
      name: 'needSellOrderHandle',
      desc: '',
      args: [],
    );
  }

  /// `购买待付款`
  String get buyOrderWaitPay {
    return Intl.message(
      '购买待付款',
      name: 'buyOrderWaitPay',
      desc: '',
      args: [],
    );
  }

  /// `您当前有购买待付款的物品，请前往付款`
  String get buyOrderWaitPayDesc {
    return Intl.message(
      '您当前有购买待付款的物品，请前往付款',
      name: 'buyOrderWaitPayDesc',
      desc: '',
      args: [],
    );
  }

  /// `您有交易等待令牌确认`
  String get needGuardConfirmDesc {
    return Intl.message(
      '您有交易等待令牌确认',
      name: 'needGuardConfirmDesc',
      desc: '',
      args: [],
    );
  }

  /// `card number error`
  String get bankcardNumberError {
    return Intl.message(
      'card number error',
      name: 'bankcardNumberError',
      desc: '',
      args: [],
    );
  }

  /// `最近7天`
  String get recentlySevenDays {
    return Intl.message(
      '最近7天',
      name: 'recentlySevenDays',
      desc: '',
      args: [],
    );
  }

  /// `最近30天`
  String get recentlyThirtyDays {
    return Intl.message(
      '最近30天',
      name: 'recentlyThirtyDays',
      desc: '',
      args: [],
    );
  }

  /// `最近60天`
  String get recentlySixtyDays {
    return Intl.message(
      '最近60天',
      name: 'recentlySixtyDays',
      desc: '',
      args: [],
    );
  }

  /// `加载中，请稍后`
  String get loadingWaitMoment {
    return Intl.message(
      '加载中，请稍后',
      name: 'loadingWaitMoment',
      desc: '',
      args: [],
    );
  }

  /// `加载出错，点击重试`
  String get loadErrorClickRetry {
    return Intl.message(
      '加载出错，点击重试',
      name: 'loadErrorClickRetry',
      desc: '',
      args: [],
    );
  }

  /// `没有数据`
  String get noData {
    return Intl.message(
      '没有数据',
      name: 'noData',
      desc: '',
      args: [],
    );
  }

  /// `完成`
  String get complete {
    return Intl.message(
      '完成',
      name: 'complete',
      desc: '',
      args: [],
    );
  }

  /// `数据不存在en`
  String get dataNotFound {
    return Intl.message(
      '数据不存在en',
      name: 'dataNotFound',
      desc: '',
      args: [],
    );
  }

  /// `小时`
  String get timeUnitHour {
    return Intl.message(
      '小时',
      name: 'timeUnitHour',
      desc: '',
      args: [],
    );
  }

  /// `分钟`
  String get timeUnitMinute {
    return Intl.message(
      '分钟',
      name: 'timeUnitMinute',
      desc: '',
      args: [],
    );
  }

  /// `秒`
  String get timeUnitSecond {
    return Intl.message(
      '秒',
      name: 'timeUnitSecond',
      desc: '',
      args: [],
    );
  }

  /// `{num} 年前`
  String agoYears(Object num) {
    return Intl.message(
      '$num 年前',
      name: 'agoYears',
      desc: '',
      args: [num],
    );
  }

  /// `{num} 天前`
  String agoDays(Object num) {
    return Intl.message(
      '$num 天前',
      name: 'agoDays',
      desc: '',
      args: [num],
    );
  }

  /// `{num} 小时前`
  String agoHours(Object num) {
    return Intl.message(
      '$num 小时前',
      name: 'agoHours',
      desc: '',
      args: [num],
    );
  }

  /// `{num} 分钟前`
  String agoMinutes(Object num) {
    return Intl.message(
      '$num 分钟前',
      name: 'agoMinutes',
      desc: '',
      args: [num],
    );
  }

  /// `最近交易`
  String get recentOrders {
    return Intl.message(
      '最近交易',
      name: 'recentOrders',
      desc: '',
      args: [],
    );
  }

  /// `总共成交{num}件饰品`
  String recentOrderNumbers(Object num) {
    return Intl.message(
      '总共成交$num件饰品',
      name: 'recentOrderNumbers',
      desc: '',
      args: [num],
    );
  }

  /// `版本更新`
  String get versionUpdate {
    return Intl.message(
      '版本更新',
      name: 'versionUpdate',
      desc: '',
      args: [],
    );
  }

  /// `忽略`
  String get ignore {
    return Intl.message(
      '忽略',
      name: 'ignore',
      desc: '',
      args: [],
    );
  }

  /// `立即更新`
  String get updateNow {
    return Intl.message(
      '立即更新',
      name: 'updateNow',
      desc: '',
      args: [],
    );
  }

  /// `放弃`
  String get giveUp {
    return Intl.message(
      '放弃',
      name: 'giveUp',
      desc: '',
      args: [],
    );
  }

  /// `提示`
  String get tips {
    return Intl.message(
      '提示',
      name: 'tips',
      desc: '',
      args: [],
    );
  }

  /// `返回，视为您放弃本次“0元购”活动`
  String get tipsZeroBuyActivityGiveUp {
    return Intl.message(
      '返回，视为您放弃本次“0元购”活动',
      name: 'tipsZeroBuyActivityGiveUp',
      desc: '',
      args: [],
    );
  }

  /// `点击购买`
  String get clickToBuy {
    return Intl.message(
      '点击购买',
      name: 'clickToBuy',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO Steam饰品交易平台 en`
  String get webCS2GOPlatform {
    return Intl.message(
      'CS2GO Steam饰品交易平台 en',
      name: 'webCS2GOPlatform',
      desc: '',
      args: [],
    );
  }

  /// `更快、更便宜、更安全en`
  String get webFasterCheaperSafer {
    return Intl.message(
      '更快、更便宜、更安全en',
      name: 'webFasterCheaperSafer',
      desc: '',
      args: [],
    );
  }

  /// `open`
  String get open {
    return Intl.message(
      'open',
      name: 'open',
      desc: '',
      args: [],
    );
  }

  /// `{num}求购`
  String currentWantingNum(Object num) {
    return Intl.message(
      '$num求购',
      name: 'currentWantingNum',
      desc: '',
      args: [num],
    );
  }

  /// `Balance`
  String get balanceWithdrawal {
    return Intl.message(
      'Balance',
      name: 'balanceWithdrawal',
      desc: '',
      args: [],
    );
  }

  /// `该余额是通过售卖饰品道具获得，可提现`
  String get balanceWithdrawalDesc {
    return Intl.message(
      '该余额是通过售卖饰品道具获得，可提现',
      name: 'balanceWithdrawalDesc',
      desc: '',
      args: [],
    );
  }

  /// `Balance no withdraw`
  String get balanceNoWithdrawal {
    return Intl.message(
      'Balance no withdraw',
      name: 'balanceNoWithdrawal',
      desc: '',
      args: [],
    );
  }

  /// `该余额是通过充值获得，只能用于饰品购买，不可提现（进行余额支出时，优先使用此余额）`
  String get balanceNoWithdrawalDesc {
    return Intl.message(
      '该余额是通过充值获得，只能用于饰品购买，不可提现（进行余额支出时，优先使用此余额）',
      name: 'balanceNoWithdrawalDesc',
      desc: '',
      args: [],
    );
  }

  /// `Frozen balance`
  String get balanceFrozen {
    return Intl.message(
      'Frozen balance',
      name: 'balanceFrozen',
      desc: '',
      args: [],
    );
  }

  /// `求购或账号违规冻结的余额，包含可提现和不可提现余额`
  String get balanceFrozenDesc {
    return Intl.message(
      '求购或账号违规冻结的余额，包含可提现和不可提现余额',
      name: 'balanceFrozenDesc',
      desc: '',
      args: [],
    );
  }

  /// `无法获取Steam注册时间 en`
  String get steamRegisterTimeUnavailable {
    return Intl.message(
      '无法获取Steam注册时间 en',
      name: 'steamRegisterTimeUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Steam账号不符，请重新验证 en`
  String get steamAccountNotMatch {
    return Intl.message(
      'Steam账号不符，请重新验证 en',
      name: 'steamAccountNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO 新功能`
  String get webBannerShareIntroduceTitle {
    return Intl.message(
      'CS2GO 新功能',
      name: 'webBannerShareIntroduceTitle',
      desc: '',
      args: [],
    );
  }

  /// `为了及时通知您发货，请验证手机号`
  String get bindPhoneDescribe {
    return Intl.message(
      '为了及时通知您发货，请验证手机号',
      name: 'bindPhoneDescribe',
      desc: '',
      args: [],
    );
  }

  /// `请验证您需要更换的手机号`
  String get replaceBindPhoneDescribe {
    return Intl.message(
      '请验证您需要更换的手机号',
      name: 'replaceBindPhoneDescribe',
      desc: '',
      args: [],
    );
  }

  /// `您的手机号仅用于接受交易信息，CS2GO不会通过手机号向您索要Steam账号或者其他信息`
  String get bindPhoneDescribeDetailed {
    return Intl.message(
      '您的手机号仅用于接受交易信息，CS2GO不会通过手机号向您索要Steam账号或者其他信息',
      name: 'bindPhoneDescribeDetailed',
      desc: '',
      args: [],
    );
  }

  /// `请输入手机号`
  String get pleaseInputPhoneNumber {
    return Intl.message(
      '请输入手机号',
      name: 'pleaseInputPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `请您输入短信验证码`
  String get bindPhoneInputCodeDescribe {
    return Intl.message(
      '请您输入短信验证码',
      name: 'bindPhoneInputCodeDescribe',
      desc: '',
      args: [],
    );
  }

  /// `请输入验证码`
  String get pleaseInputVerificationCode {
    return Intl.message(
      '请输入验证码',
      name: 'pleaseInputVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `验证码错误，请重新输入`
  String get errorTipsVerificationCodePleaseInputAgain {
    return Intl.message(
      '验证码错误，请重新输入',
      name: 'errorTipsVerificationCodePleaseInputAgain',
      desc: '',
      args: [],
    );
  }

  /// `邀请码`
  String get inviteCode {
    return Intl.message(
      '邀请码',
      name: 'inviteCode',
      desc: '',
      args: [],
    );
  }

  /// `Buy tips`
  String get buyTips {
    return Intl.message(
      'Buy tips',
      name: 'buyTips',
      desc: '',
      args: [],
    );
  }

  /// `1.您发起报价后，卖家将在12小时内回应报价。en`
  String get buyTips1 {
    return Intl.message(
      '1.您发起报价后，卖家将在12小时内回应报价。en',
      name: 'buyTips1',
      desc: '',
      args: [],
    );
  }

  /// `2.卖家恶意取消、修改、超时将受到系统惩罚，并原路退款。en`
  String get buyTips2 {
    return Intl.message(
      '2.卖家恶意取消、修改、超时将受到系统惩罚，并原路退款。en',
      name: 'buyTips2',
      desc: '',
      args: [],
    );
  }

  /// `3.如需取消报价，请在付款30分钟后取消报价，否则将受到系统惩罚。en`
  String get buyTips3 {
    return Intl.message(
      '3.如需取消报价，请在付款30分钟后取消报价，否则将受到系统惩罚。en',
      name: 'buyTips3',
      desc: '',
      args: [],
    );
  }

  /// `*卖家回应报价后，您无需再确认收货，请不要接受卖家修改后的steam交易报价en`
  String get buyTips4 {
    return Intl.message(
      '*卖家回应报价后，您无需再确认收货，请不要接受卖家修改后的steam交易报价en',
      name: 'buyTips4',
      desc: '',
      args: [],
    );
  }

  /// `1.购买成功后，卖家将在12小时内发起报价。en`
  String get buyTips5 {
    return Intl.message(
      '1.购买成功后，卖家将在12小时内发起报价。en',
      name: 'buyTips5',
      desc: '',
      args: [],
    );
  }

  /// `2.买家恶意取消，超时和修改报价，将受到系统惩罚。en`
  String get buyTips6 {
    return Intl.message(
      '2.买家恶意取消，超时和修改报价，将受到系统惩罚。en',
      name: 'buyTips6',
      desc: '',
      args: [],
    );
  }

  /// `*卖家发起报价后，您需要在12小时内确认收货，请留意消息通知。en`
  String get buyTips7 {
    return Intl.message(
      '*卖家发起报价后，您需要在12小时内确认收货，请留意消息通知。en',
      name: 'buyTips7',
      desc: '',
      args: [],
    );
  }

  /// `自定义`
  String get custom {
    return Intl.message(
      '自定义',
      name: 'custom',
      desc: '',
      args: [],
    );
  }

  /// `订单不存在en`
  String get orderNotExist {
    return Intl.message(
      '订单不存在en',
      name: 'orderNotExist',
      desc: '',
      args: [],
    );
  }

  /// `属性描述`
  String get propertyDescription {
    return Intl.message(
      '属性描述',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `确认手机号en`
  String get confirmPhoneNumber {
    return Intl.message(
      '确认手机号en',
      name: 'confirmPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `确认验证码en`
  String get confirmVertificationCode {
    return Intl.message(
      '确认验证码en',
      name: 'confirmVertificationCode',
      desc: '',
      args: [],
    );
  }

  /// `支付失败，请重新操作en`
  String get payFailedPleaseRetry {
    return Intl.message(
      '支付失败，请重新操作en',
      name: 'payFailedPleaseRetry',
      desc: '',
      args: [],
    );
  }

  /// `重新发送`
  String get resendCode {
    return Intl.message(
      '重新发送',
      name: 'resendCode',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'th'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
