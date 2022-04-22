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

  /// `Stock`
  String get tabBarItemStock {
    return Intl.message(
      'Stock',
      name: 'tabBarItemStock',
      desc: '',
      args: [],
    );
  }

  /// `My`
  String get tabBarItemMine {
    return Intl.message(
      'My',
      name: 'tabBarItemMine',
      desc: '',
      args: [],
    );
  }

  /// `Demo`
  String get tabBarItemDemo {
    return Intl.message(
      'Demo',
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

  /// `No network,try refresh`
  String get placeholderErrorMsg {
    return Intl.message(
      'No network,try refresh',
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

  /// `Invalid date`
  String get placeholderInvalidDataMsg {
    return Intl.message(
      'Invalid date',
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

  /// `My sale`
  String get mineMenuSectionTitleMySell {
    return Intl.message(
      'My sale',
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

  /// `My want`
  String get mineMenuItemTitleMyWant {
    return Intl.message(
      'My want',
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

  /// `Wait for send`
  String get mineMenuItemTitleWaitSend {
    return Intl.message(
      'Wait for send',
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

  /// `Balance no withdraw`
  String get walletOrderNoWithdrawalBalance {
    return Intl.message(
      'Balance no withdraw',
      name: 'walletOrderNoWithdrawalBalance',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get walletOrderWithdrawalBalance {
    return Intl.message(
      'Balance',
      name: 'walletOrderWithdrawalBalance',
      desc: '',
      args: [],
    );
  }

  /// `Frozen balance`
  String get walletOrderFrozenBalance {
    return Intl.message(
      'Frozen balance',
      name: 'walletOrderFrozenBalance',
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

  /// `Buy`
  String get commonBtnTitleBuy {
    return Intl.message(
      'Buy',
      name: 'commonBtnTitleBuy',
      desc: '',
      args: [],
    );
  }

  /// `Go to market`
  String get commonBtnTitleToMarket {
    return Intl.message(
      'Go to market',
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

  /// ` on sale`
  String get currentSellingNum {
    return Intl.message(
      ' on sale',
      name: 'currentSellingNum',
      desc: '',
      args: [],
    );
  }

  /// `Setting`
  String get setting {
    return Intl.message(
      'Setting',
      name: 'setting',
      desc: '',
      args: [],
    );
  }

  /// `Account Setting`
  String get settingAccount {
    return Intl.message(
      'Account Setting',
      name: 'settingAccount',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get settingLanguage {
    return Intl.message(
      'Language',
      name: 'settingLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Notification`
  String get settingPush {
    return Intl.message(
      'Notification',
      name: 'settingPush',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get settingAbout {
    return Intl.message(
      'About',
      name: 'settingAbout',
      desc: '',
      args: [],
    );
  }

  /// `Sign out`
  String get logOut {
    return Intl.message(
      'Sign out',
      name: 'logOut',
      desc: '',
      args: [],
    );
  }

  /// `Sure to sign out?`
  String get sureLogOut {
    return Intl.message(
      'Sure to sign out?',
      name: 'sureLogOut',
      desc: '',
      args: [],
    );
  }

  /// `Failed to sign out `
  String get logOutError {
    return Intl.message(
      'Failed to sign out ',
      name: 'logOutError',
      desc: '',
      args: [],
    );
  }

  /// `Avatar`
  String get avatar {
    return Intl.message(
      'Avatar',
      name: 'avatar',
      desc: '',
      args: [],
    );
  }

  /// `Nickname`
  String get nickName {
    return Intl.message(
      'Nickname',
      name: 'nickName',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get phoneNumber {
    return Intl.message(
      'Phone',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Bind phone`
  String get bindPhoneNumber {
    return Intl.message(
      'Bind phone',
      name: 'bindPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Binding phone succeed`
  String get bindPhoneNumberSuc {
    return Intl.message(
      'Binding phone succeed',
      name: 'bindPhoneNumberSuc',
      desc: '',
      args: [],
    );
  }

  /// `Binding phone failed`
  String get bindPhoneNumberError {
    return Intl.message(
      'Binding phone failed',
      name: 'bindPhoneNumberError',
      desc: '',
      args: [],
    );
  }

  /// `Trade notice`
  String get noticeTransaction {
    return Intl.message(
      'Trade notice',
      name: 'noticeTransaction',
      desc: '',
      args: [],
    );
  }

  /// `System notice`
  String get noticeSystem {
    return Intl.message(
      'System notice',
      name: 'noticeSystem',
      desc: '',
      args: [],
    );
  }

  /// `All read`
  String get allHadRead {
    return Intl.message(
      'All read',
      name: 'allHadRead',
      desc: '',
      args: [],
    );
  }

  /// `Follow`
  String get follow {
    return Intl.message(
      'Follow',
      name: 'follow',
      desc: '',
      args: [],
    );
  }

  /// `Followed`
  String get hadFollow {
    return Intl.message(
      'Followed',
      name: 'hadFollow',
      desc: '',
      args: [],
    );
  }

  /// `Seller profile`
  String get sellerMsg {
    return Intl.message(
      'Seller profile',
      name: 'sellerMsg',
      desc: '',
      args: [],
    );
  }

  /// `appearance`
  String get appearance {
    return Intl.message(
      'appearance',
      name: 'appearance',
      desc: '',
      args: [],
    );
  }

  /// `paint seed`
  String get paintSeed {
    return Intl.message(
      'paint seed',
      name: 'paintSeed',
      desc: '',
      args: [],
    );
  }

  /// `skin number`
  String get skinNumber {
    return Intl.message(
      'skin number',
      name: 'skinNumber',
      desc: '',
      args: [],
    );
  }

  /// `stickers`
  String get stickers {
    return Intl.message(
      'stickers',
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

  /// `total sold `
  String get totalSell {
    return Intl.message(
      'total sold ',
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

  /// `Please type name to search`
  String get hintsSearchAccessory {
    return Intl.message(
      'Please type name to search',
      name: 'hintsSearchAccessory',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message(
      'All',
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

  /// `苹果支付en`
  String get applePay {
    return Intl.message(
      '苹果支付en',
      name: 'applePay',
      desc: '',
      args: [],
    );
  }

  /// `PaySolution`
  String get paySolution {
    return Intl.message(
      'PaySolution',
      name: 'paySolution',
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

  /// `Confirm`
  String get commonBtnTitleConfirm {
    return Intl.message(
      'Confirm',
      name: 'commonBtnTitleConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get commonBtnTitleReset {
    return Intl.message(
      'Reset',
      name: 'commonBtnTitleReset',
      desc: '',
      args: [],
    );
  }

  /// `Please type in paint seed number 0-1000`
  String get hintTextInputTemplateNumber {
    return Intl.message(
      'Please type in paint seed number 0-1000',
      name: 'hintTextInputTemplateNumber',
      desc: '',
      args: [],
    );
  }

  /// `Lowest price`
  String get hintTextInputMinPrice {
    return Intl.message(
      'Lowest price',
      name: 'hintTextInputMinPrice',
      desc: '',
      args: [],
    );
  }

  /// `Highest price`
  String get hintTextInputMaxPrice {
    return Intl.message(
      'Highest price',
      name: 'hintTextInputMaxPrice',
      desc: '',
      args: [],
    );
  }

  /// `Please type in price`
  String get hintTextInputPrice {
    return Intl.message(
      'Please type in price',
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

  /// `default order`
  String get filterSortDefault {
    return Intl.message(
      'default order',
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

  /// `磨损升序en`
  String get filterSortAbrasionAscending {
    return Intl.message(
      '磨损升序en',
      name: 'filterSortAbrasionAscending',
      desc: '',
      args: [],
    );
  }

  /// `磨损降序en`
  String get filterSortAbrasionDescending {
    return Intl.message(
      '磨损降序en',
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

  /// `Hot`
  String get hotRecommend {
    return Intl.message(
      'Hot',
      name: 'hotRecommend',
      desc: '',
      args: [],
    );
  }

  /// `hot items`
  String get hotRecommendTitle {
    return Intl.message(
      'hot items',
      name: 'hotRecommendTitle',
      desc: '',
      args: [],
    );
  }

  /// `Chosen items`
  String get carefullyOrnaments {
    return Intl.message(
      'Chosen items',
      name: 'carefullyOrnaments',
      desc: '',
      args: [],
    );
  }

  /// `chosen items`
  String get carefullyOrnamentsTitle {
    return Intl.message(
      'chosen items',
      name: 'carefullyOrnamentsTitle',
      desc: '',
      args: [],
    );
  }

  /// `more`
  String get more {
    return Intl.message(
      'more',
      name: 'more',
      desc: '',
      args: [],
    );
  }

  /// `Reference price:`
  String get referencePrice {
    return Intl.message(
      'Reference price:',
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

  /// `Transactions`
  String get commonBtnTitleDealHistory {
    return Intl.message(
      'Transactions',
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

  /// `1.卖家发起供应报价后，您（求购方）需要在12小时内接受报价，en`
  String get wantNoticeFirst {
    return Intl.message(
      '1.卖家发起供应报价后，您（求购方）需要在12小时内接受报价，en',
      name: 'wantNoticeFirst',
      desc: '',
      args: [],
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

  /// `Purchasing`
  String get wanting {
    return Intl.message(
      'Purchasing',
      name: 'wanting',
      desc: '',
      args: [],
    );
  }

  /// `Purchase records`
  String get wantRecords {
    return Intl.message(
      'Purchase records',
      name: 'wantRecords',
      desc: '',
      args: [],
    );
  }

  /// `Purchase`
  String get wantLaunch {
    return Intl.message(
      'Purchase',
      name: 'wantLaunch',
      desc: '',
      args: [],
    );
  }

  /// `items,frozen money `
  String get wantFrozenAmount {
    return Intl.message(
      'items,frozen money ',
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

  /// `您支付成功后，5分钟请发送Steam报价，卖家将在12小时内发货en`
  String get buyPaymentNotice {
    return Intl.message(
      '您支付成功后，5分钟请发送Steam报价，卖家将在12小时内发货en',
      name: 'buyPaymentNotice',
      desc: '',
      args: [],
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

  /// `Sell items`
  String get goodsToTheShelves {
    return Intl.message(
      'Sell items',
      name: 'goodsToTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `Sell`
  String get toTheShelves {
    return Intl.message(
      'Sell',
      name: 'toTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `Confirm to sell`
  String get toTheShelvesConfirm {
    return Intl.message(
      'Confirm to sell',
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

  /// `Set prices`
  String get oneKeyFixPrice {
    return Intl.message(
      'Set prices',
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

  /// `select all`
  String get allSelect {
    return Intl.message(
      'select all',
      name: 'allSelect',
      desc: '',
      args: [],
    );
  }

  /// `predicted revenue`
  String get preIncome {
    return Intl.message(
      'predicted revenue',
      name: 'preIncome',
      desc: '',
      args: [],
    );
  }

  /// `on sale`
  String get sellingThird {
    return Intl.message(
      'on sale',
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

  /// `Float`
  String get abrasion {
    return Intl.message(
      'Float',
      name: 'abrasion',
      desc: '',
      args: [],
    );
  }

  /// `元en`
  String get monetaryUnit {
    return Intl.message(
      '元en',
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

  /// `Sign in / Sign up`
  String get loginOrRegister {
    return Intl.message(
      'Sign in / Sign up',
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

  /// `Sign in by Steam`
  String get loginBySteam {
    return Intl.message(
      'Sign in by Steam',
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

  /// `Steam inventory privilege`
  String get inventoryDisclosureSteam {
    return Intl.message(
      'Steam inventory privilege',
      name: 'inventoryDisclosureSteam',
      desc: '',
      args: [],
    );
  }

  /// `public`
  String get published {
    return Intl.message(
      'public',
      name: 'published',
      desc: '',
      args: [],
    );
  }

  /// `not public`
  String get unpublished {
    return Intl.message(
      'not public',
      name: 'unpublished',
      desc: '',
      args: [],
    );
  }

  /// `Steam trade url`
  String get tradeUrlSteam {
    return Intl.message(
      'Steam trade url',
      name: 'tradeUrlSteam',
      desc: '',
      args: [],
    );
  }

  /// `Seller need set inventory privilege to public and provide Steam API KEY to check trade offers，API KEY can be used to check and cancel trade offer,but cannot be used to create nor accept trade offer.`
  String get getApiKeyReasonTips {
    return Intl.message(
      'Seller need set inventory privilege to public and provide Steam API KEY to check trade offers，API KEY can be used to check and cancel trade offer,but cannot be used to create nor accept trade offer.',
      name: 'getApiKeyReasonTips',
      desc: '',
      args: [],
    );
  }

  /// `1.If you haven't create API KEY, click "go to obtain" to create(you need charge 5 dollars to open the Steam market)`
  String get getSteamInfoRemindFirst {
    return Intl.message(
      '1.If you haven\'t create API KEY, click "go to obtain" to create(you need charge 5 dollars to open the Steam market)',
      name: 'getSteamInfoRemindFirst',
      desc: '',
      args: [],
    );
  }

  /// `2.Steam account must be bound Steam Guard and over 7 days.`
  String get getSteamInfoRemindSecond {
    return Intl.message(
      '2.Steam account must be bound Steam Guard and over 7 days.',
      name: 'getSteamInfoRemindSecond',
      desc: '',
      args: [],
    );
  }

  /// `Please don't click any other links on other websites, or your API KEY may be embezzled`
  String get getSteamInfoRemindHighlight {
    return Intl.message(
      'Please don\'t click any other links on other websites, or your API KEY may be embezzled',
      name: 'getSteamInfoRemindHighlight',
      desc: '',
      args: [],
    );
  }

  /// `Set automatically`
  String get oneKeySet {
    return Intl.message(
      'Set automatically',
      name: 'oneKeySet',
      desc: '',
      args: [],
    );
  }

  /// `Complete setup`
  String get completeSetup {
    return Intl.message(
      'Complete setup',
      name: 'completeSetup',
      desc: '',
      args: [],
    );
  }

  /// `skip`
  String get skip {
    return Intl.message(
      'skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `join Steam time:`
  String get registrationTimeSteam {
    return Intl.message(
      'join Steam time:',
      name: 'registrationTimeSteam',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get normalTransaction {
    return Intl.message(
      'Available',
      name: 'normalTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Cannot trade`
  String get noneTransaction {
    return Intl.message(
      'Cannot trade',
      name: 'noneTransaction',
      desc: '',
      args: [],
    );
  }

  /// `go to obtain`
  String get goToGet {
    return Intl.message(
      'go to obtain',
      name: 'goToGet',
      desc: '',
      args: [],
    );
  }

  /// `go to set`
  String get goToPublic {
    return Intl.message(
      'go to set',
      name: 'goToPublic',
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

  /// `set it public`
  String get settingPublic {
    return Intl.message(
      'set it public',
      name: 'settingPublic',
      desc: '',
      args: [],
    );
  }

  /// `obtain`
  String get obtain {
    return Intl.message(
      'obtain',
      name: 'obtain',
      desc: '',
      args: [],
    );
  }

  /// `Problems with binding Steam? Please go to "Help center""Feedback"`
  String get bindSteamHadProblemRemind {
    return Intl.message(
      'Problems with binding Steam? Please go to "Help center""Feedback"',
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

  /// `Market`
  String get weaponMall {
    return Intl.message(
      'Market',
      name: 'weaponMall',
      desc: '',
      args: [],
    );
  }

  /// `Steam无法交易/未绑定令牌，无法开启店铺en`
  String get steamUnTradableShowMsg {
    return Intl.message(
      'Steam无法交易/未绑定令牌，无法开启店铺en',
      name: 'steamUnTradableShowMsg',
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

  /// `User agreement`
  String get userAgreement {
    return Intl.message(
      'User agreement',
      name: 'userAgreement',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Agreement`
  String get privacyAgreement {
    return Intl.message(
      'Privacy Agreement',
      name: 'privacyAgreement',
      desc: '',
      args: [],
    );
  }

  /// `Cookie terms`
  String get cookieClause {
    return Intl.message(
      'Cookie terms',
      name: 'cookieClause',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get accountMsg {
    return Intl.message(
      'Profile',
      name: 'accountMsg',
      desc: '',
      args: [],
    );
  }

  /// `trade assistant`
  String get quotationAssistant {
    return Intl.message(
      'trade assistant',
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

  /// `Will be used to inform you of account and transaction information`
  String get bindPhoneRemindMsg {
    return Intl.message(
      'Will be used to inform you of account and transaction information',
      name: 'bindPhoneRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `Confirm to bind`
  String get confirmBinding {
    return Intl.message(
      'Confirm to bind',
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
  String get inputCodeVerfication {
    return Intl.message(
      'Please type in verification code',
      name: 'inputCodeVerfication',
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
  String get pleaseInputRealCodeVerfication {
    return Intl.message(
      'Please type in correct verification code',
      name: 'pleaseInputRealCodeVerfication',
      desc: '',
      args: [],
    );
  }

  /// `Verification code is sent`
  String get codeVerficationHadSend {
    return Intl.message(
      'Verification code is sent',
      name: 'codeVerficationHadSend',
      desc: '',
      args: [],
    );
  }

  /// `Fail to send verification code`
  String get codeVerficationSendError {
    return Intl.message(
      'Fail to send verification code',
      name: 'codeVerficationSendError',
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

  /// `Succeed to set inventory public`
  String get openInventoryVisibleSuccess {
    return Intl.message(
      'Succeed to set inventory public',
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

  /// `店铺离线en`
  String get shopOffline {
    return Intl.message(
      '店铺离线en',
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

  /// `和en`
  String get and {
    return Intl.message(
      '和en',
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

  /// `提现金额en`
  String get withdrawAmount {
    return Intl.message(
      '提现金额en',
      name: 'withdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `请输入提现金额en`
  String get pleaseInputWithdrawAmount {
    return Intl.message(
      '请输入提现金额en',
      name: 'pleaseInputWithdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `收款账号en`
  String get withdrawIncomeAccount {
    return Intl.message(
      '收款账号en',
      name: 'withdrawIncomeAccount',
      desc: '',
      args: [],
    );
  }

  /// `服务费en`
  String get serviceFee {
    return Intl.message(
      '服务费en',
      name: 'serviceFee',
      desc: '',
      args: [],
    );
  }

  /// `查看提现记录en`
  String get showWithdrawLog {
    return Intl.message(
      '查看提现记录en',
      name: 'showWithdrawLog',
      desc: '',
      args: [],
    );
  }

  /// `提现须知en`
  String get withdrawNote {
    return Intl.message(
      '提现须知en',
      name: 'withdrawNote',
      desc: '',
      args: [],
    );
  }

  /// `1.提现限额 {min}~{max}，单日最多提现 {count} 次en`
  String withdrawNote1(Object min, Object max, Object count) {
    return Intl.message(
      '1.提现限额 $min~$max，单日最多提现 $count 次en',
      name: 'withdrawNote1',
      desc: '',
      args: [min, max, count],
    );
  }

  /// `2.提现手续费 {rate}，最低 {min} 元，向上取整en`
  String withdrawNote2(Object rate, Object min) {
    return Intl.message(
      '2.提现手续费 $rate，最低 $min 元，向上取整en',
      name: 'withdrawNote2',
      desc: '',
      args: [rate, min],
    );
  }

  /// `提现记录en`
  String get withdrawLog {
    return Intl.message(
      '提现记录en',
      name: 'withdrawLog',
      desc: '',
      args: [],
    );
  }

  /// `充值记录en`
  String get rechargeLog {
    return Intl.message(
      '充值记录en',
      name: 'rechargeLog',
      desc: '',
      args: [],
    );
  }

  /// `处理中en`
  String get processing {
    return Intl.message(
      '处理中en',
      name: 'processing',
      desc: '',
      args: [],
    );
  }

  /// `解析中en`
  String get decoding2D3D {
    return Intl.message(
      '解析中en',
      name: 'decoding2D3D',
      desc: '',
      args: [],
    );
  }

  /// `普通en`
  String get ordinary {
    return Intl.message(
      '普通en',
      name: 'ordinary',
      desc: '',
      args: [],
    );
  }

  /// `纪念en`
  String get anniversary {
    return Intl.message(
      '纪念en',
      name: 'anniversary',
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
