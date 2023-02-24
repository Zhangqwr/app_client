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

  /// `APPName`
  String get appName {
    return Intl.message(
      'APPName',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `Language {name}`
  String currentLanguage(Object name) {
    return Intl.message(
      'Language $name',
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

  /// `Operation`
  String get operation {
    return Intl.message(
      'Operation',
      name: 'operation',
      desc: '',
      args: [],
    );
  }

  /// `Send the trade offer`
  String get sendTradeOffer {
    return Intl.message(
      'Send the trade offer',
      name: 'sendTradeOffer',
      desc: '',
      args: [],
    );
  }

  /// `Please retry`
  String get pleaseRetry {
    return Intl.message(
      'Please retry',
      name: 'pleaseRetry',
      desc: '',
      args: [],
    );
  }

  /// `Please login`
  String get pleaseLogin {
    return Intl.message(
      'Please login',
      name: 'pleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `Wrong Steam account, please login again.`
  String get wrongSteamAccountError {
    return Intl.message(
      'Wrong Steam account, please login again.',
      name: 'wrongSteamAccountError',
      desc: '',
      args: [],
    );
  }

  /// `Please login your Steam account.`
  String get steamCookieExpiredError {
    return Intl.message(
      'Please login your Steam account.',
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

  /// `Component`
  String get tabBarItemDemo {
    return Intl.message(
      'Component',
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

  /// `Orders`
  String get mineMenuSectionTitleMyBuy {
    return Intl.message(
      'Orders',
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

  /// `Buy`
  String get commonBtnTitleBuy {
    return Intl.message(
      'Buy',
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

  /// `No collection`
  String get noCollectClass {
    return Intl.message(
      'No collection',
      name: 'noCollectClass',
      desc: '',
      args: [],
    );
  }

  /// `Please type in category name`
  String get hintTextInputClassName {
    return Intl.message(
      'Please type in category name',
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

  /// `On sell`
  String get currentSellingNum {
    return Intl.message(
      'On sell',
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

  /// `Push notification`
  String get settingPush {
    return Intl.message(
      'Push notification',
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

  /// `Logout`
  String get logOut {
    return Intl.message(
      'Logout',
      name: 'logOut',
      desc: '',
      args: [],
    );
  }

  /// `Sure to log out?`
  String get sureLogOut {
    return Intl.message(
      'Sure to log out?',
      name: 'sureLogOut',
      desc: '',
      args: [],
    );
  }

  /// `Logout failure`
  String get logOutError {
    return Intl.message(
      'Logout failure',
      name: 'logOutError',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get avatar {
    return Intl.message(
      'Profile',
      name: 'avatar',
      desc: '',
      args: [],
    );
  }

  /// `Nick name`
  String get nickName {
    return Intl.message(
      'Nick name',
      name: 'nickName',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get phoneNumber {
    return Intl.message(
      'Phone number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Binding phone number`
  String get bindPhoneNumber {
    return Intl.message(
      'Binding phone number',
      name: 'bindPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `The phone number is bound successfully.`
  String get bindPhoneNumberSuc {
    return Intl.message(
      'The phone number is bound successfully.',
      name: 'bindPhoneNumberSuc',
      desc: '',
      args: [],
    );
  }

  /// `Failed to bind the phone number`
  String get bindPhoneNumberError {
    return Intl.message(
      'Failed to bind the phone number',
      name: 'bindPhoneNumberError',
      desc: '',
      args: [],
    );
  }

  /// `Transaction notification`
  String get noticeTransaction {
    return Intl.message(
      'Transaction notification',
      name: 'noticeTransaction',
      desc: '',
      args: [],
    );
  }

  /// `System notification`
  String get noticeSystem {
    return Intl.message(
      'System notification',
      name: 'noticeSystem',
      desc: '',
      args: [],
    );
  }

  /// `All have been read`
  String get allHadRead {
    return Intl.message(
      'All have been read',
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

  /// `The seller information`
  String get sellerMsg {
    return Intl.message(
      'The seller information',
      name: 'sellerMsg',
      desc: '',
      args: [],
    );
  }

  /// `Exterior`
  String get appearance {
    return Intl.message(
      'Exterior',
      name: 'appearance',
      desc: '',
      args: [],
    );
  }

  /// `Design templates:{code}`
  String webPaintSeed(Object code) {
    return Intl.message(
      'Design templates:$code',
      name: 'webPaintSeed',
      desc: '',
      args: [code],
    );
  }

  /// `Skin number:{code}`
  String webSkinNumber(Object code) {
    return Intl.message(
      'Skin number:$code',
      name: 'webSkinNumber',
      desc: '',
      args: [code],
    );
  }

  /// `Stickers`
  String get stickers {
    return Intl.message(
      'Stickers',
      name: 'stickers',
      desc: '',
      args: [],
    );
  }

  /// `Stickers Exterior value`
  String get stickersAbrasion {
    return Intl.message(
      'Stickers Exterior value',
      name: 'stickersAbrasion',
      desc: '',
      args: [],
    );
  }

  /// `Piece`
  String get piece {
    return Intl.message(
      'Piece',
      name: 'piece',
      desc: '',
      args: [],
    );
  }

  /// `Total sell`
  String get totalSell {
    return Intl.message(
      'Total sell',
      name: 'totalSell',
      desc: '',
      args: [],
    );
  }

  /// `7 days delivery success rate`
  String get sevenSendSucRate {
    return Intl.message(
      '7 days delivery success rate',
      name: 'sevenSendSucRate',
      desc: '',
      args: [],
    );
  }

  /// `7 days average delivery time`
  String get sevenSendTime {
    return Intl.message(
      '7 days average delivery time',
      name: 'sevenSendTime',
      desc: '',
      args: [],
    );
  }

  /// `30 days delivery success rate`
  String get thirtySendSucRate {
    return Intl.message(
      '30 days delivery success rate',
      name: 'thirtySendSucRate',
      desc: '',
      args: [],
    );
  }

  /// `30 days average delivery time`
  String get thirtySendTime {
    return Intl.message(
      '30 days average delivery time',
      name: 'thirtySendTime',
      desc: '',
      args: [],
    );
  }

  /// `The request failed. Please try again later`
  String get loadErrorTryAgainLater {
    return Intl.message(
      'The request failed. Please try again later',
      name: 'loadErrorTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `Name tags`
  String get nameTags {
    return Intl.message(
      'Name tags',
      name: 'nameTags',
      desc: '',
      args: [],
    );
  }

  /// `Items details`
  String get goodsDetail {
    return Intl.message(
      'Items details',
      name: 'goodsDetail',
      desc: '',
      args: [],
    );
  }

  /// `Invalid items`
  String get invalidGoods {
    return Intl.message(
      'Invalid items',
      name: 'invalidGoods',
      desc: '',
      args: [],
    );
  }

  /// `Buy list`
  String get orderBuyLog {
    return Intl.message(
      'Buy list',
      name: 'orderBuyLog',
      desc: '',
      args: [],
    );
  }

  /// `Please enter items name`
  String get hintsSearchAccessory {
    return Intl.message(
      'Please enter items name',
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

  /// `Buy successfully`
  String get buySuc {
    return Intl.message(
      'Buy successfully',
      name: 'buySuc',
      desc: '',
      args: [],
    );
  }

  /// `Buy  failure`
  String get buyError {
    return Intl.message(
      'Buy  failure',
      name: 'buyError',
      desc: '',
      args: [],
    );
  }

  /// `Sell successfully`
  String get sellSuc {
    return Intl.message(
      'Sell successfully',
      name: 'sellSuc',
      desc: '',
      args: [],
    );
  }

  /// `Sell failure`
  String get sellError {
    return Intl.message(
      'Sell failure',
      name: 'sellError',
      desc: '',
      args: [],
    );
  }

  /// `Purchase successfully`
  String get wantSuc {
    return Intl.message(
      'Purchase successfully',
      name: 'wantSuc',
      desc: '',
      args: [],
    );
  }

  /// `Purchase failure`
  String get wantError {
    return Intl.message(
      'Purchase failure',
      name: 'wantError',
      desc: '',
      args: [],
    );
  }

  /// `Supply successfully`
  String get supplySuc {
    return Intl.message(
      'Supply successfully',
      name: 'supplySuc',
      desc: '',
      args: [],
    );
  }

  /// `Supply failure`
  String get supplyError {
    return Intl.message(
      'Supply failure',
      name: 'supplyError',
      desc: '',
      args: [],
    );
  }

  /// `waiting for pay`
  String get waitPay {
    return Intl.message(
      'waiting for pay',
      name: 'waitPay',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for the offer`
  String get waitOffer {
    return Intl.message(
      'Waiting for the offer',
      name: 'waitOffer',
      desc: '',
      args: [],
    );
  }

  /// `waiting for delivery`
  String get waitSend {
    return Intl.message(
      'waiting for delivery',
      name: 'waitSend',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for receive it`
  String get waitReceive {
    return Intl.message(
      'Waiting for receive it',
      name: 'waitReceive',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for the seller to deliver`
  String get waitSellerSend {
    return Intl.message(
      'Waiting for the seller to deliver',
      name: 'waitSellerSend',
      desc: '',
      args: [],
    );
  }

  /// `Trading is pending, please be patient`
  String get transactionSuspendWait {
    return Intl.message(
      'Trading is pending, please be patient',
      name: 'transactionSuspendWait',
      desc: '',
      args: [],
    );
  }

  /// `Buy order`
  String get buyOrder {
    return Intl.message(
      'Buy order',
      name: 'buyOrder',
      desc: '',
      args: [],
    );
  }

  /// `Sell order`
  String get sellOrder {
    return Intl.message(
      'Sell order',
      name: 'sellOrder',
      desc: '',
      args: [],
    );
  }

  /// `Want order`
  String get wantOrder {
    return Intl.message(
      'Want order',
      name: 'wantOrder',
      desc: '',
      args: [],
    );
  }

  /// `Supply order`
  String get supplyOrder {
    return Intl.message(
      'Supply order',
      name: 'supplyOrder',
      desc: '',
      args: [],
    );
  }

  /// `Unknown order type`
  String get unknownOrderType {
    return Intl.message(
      'Unknown order type',
      name: 'unknownOrderType',
      desc: '',
      args: [],
    );
  }

  /// `BalancePay`
  String get balancePay {
    return Intl.message(
      'BalancePay',
      name: 'balancePay',
      desc: '',
      args: [],
    );
  }

  /// `AliPay`
  String get aliPay {
    return Intl.message(
      'AliPay',
      name: 'aliPay',
      desc: '',
      args: [],
    );
  }

  /// `WechatPay`
  String get wechatPay {
    return Intl.message(
      'WechatPay',
      name: 'wechatPay',
      desc: '',
      args: [],
    );
  }

  /// `Unknown way`
  String get unknownWay {
    return Intl.message(
      'Unknown way',
      name: 'unknownWay',
      desc: '',
      args: [],
    );
  }

  /// `Continue to pay`
  String get continuePay {
    return Intl.message(
      'Continue to pay',
      name: 'continuePay',
      desc: '',
      args: [],
    );
  }

  /// `Wait buyer to pay`
  String get waitBuyerPay {
    return Intl.message(
      'Wait buyer to pay',
      name: 'waitBuyerPay',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for your offer`
  String get waitYourOffer {
    return Intl.message(
      'Waiting for your offer',
      name: 'waitYourOffer',
      desc: '',
      args: [],
    );
  }

  /// `Send the offer immediately`
  String get immediatelySendOffer {
    return Intl.message(
      'Send the offer immediately',
      name: 'immediatelySendOffer',
      desc: '',
      args: [],
    );
  }

  /// `Wait the buyer's offer`
  String get waitBuyerOffer {
    return Intl.message(
      'Wait the buyer\'s offer',
      name: 'waitBuyerOffer',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for you to confirm the offer`
  String get waitYouConfirmOffer {
    return Intl.message(
      'Waiting for you to confirm the offer',
      name: 'waitYouConfirmOffer',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for you to send it`
  String get waitYourSend {
    return Intl.message(
      'Waiting for you to send it',
      name: 'waitYourSend',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for you to receive it`
  String get waitYourReceive {
    return Intl.message(
      'Waiting for you to receive it',
      name: 'waitYourReceive',
      desc: '',
      args: [],
    );
  }

  /// `Immediately receive it.`
  String get immediatelyReceive {
    return Intl.message(
      'Immediately receive it.',
      name: 'immediatelyReceive',
      desc: '',
      args: [],
    );
  }

  /// `Go to Steam for delivery`
  String get turnToSteamSend {
    return Intl.message(
      'Go to Steam for delivery',
      name: 'turnToSteamSend',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for the buyer to receive`
  String get waitBuyerReceive {
    return Intl.message(
      'Waiting for the buyer to receive',
      name: 'waitBuyerReceive',
      desc: '',
      args: [],
    );
  }

  /// `Go to token confirmation`
  String get turnToConfirm {
    return Intl.message(
      'Go to token confirmation',
      name: 'turnToConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Order detail`
  String get orderDetail {
    return Intl.message(
      'Order detail',
      name: 'orderDetail',
      desc: '',
      args: [],
    );
  }

  /// `Buyer`
  String get buyer {
    return Intl.message(
      'Buyer',
      name: 'buyer',
      desc: '',
      args: [],
    );
  }

  /// `Seller`
  String get seller {
    return Intl.message(
      'Seller',
      name: 'seller',
      desc: '',
      args: [],
    );
  }

  /// `Buyer join Steam：`
  String get buyerJoinSteam {
    return Intl.message(
      'Buyer join Steam：',
      name: 'buyerJoinSteam',
      desc: '',
      args: [],
    );
  }

  /// `Seller join Steam：`
  String get sellerJoinSteam {
    return Intl.message(
      'Seller join Steam：',
      name: 'sellerJoinSteam',
      desc: '',
      args: [],
    );
  }

  /// `Lack of buyer and seller time`
  String get lackBuyerAndSellerTime {
    return Intl.message(
      'Lack of buyer and seller time',
      name: 'lackBuyerAndSellerTime',
      desc: '',
      args: [],
    );
  }

  /// `Expires time`
  String get expiresTime {
    return Intl.message(
      'Expires time',
      name: 'expiresTime',
      desc: '',
      args: [],
    );
  }

  /// `Unknown error`
  String get unknownError {
    return Intl.message(
      'Unknown error',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Succeed`
  String get success {
    return Intl.message(
      'Succeed',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `Failed`
  String get fail {
    return Intl.message(
      'Failed',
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

  /// `Please enter the number 0-1000`
  String get hintTextInputTemplateNumber {
    return Intl.message(
      'Please enter the number 0-1000',
      name: 'hintTextInputTemplateNumber',
      desc: '',
      args: [],
    );
  }

  /// `The min price`
  String get hintTextInputMinPrice {
    return Intl.message(
      'The min price',
      name: 'hintTextInputMinPrice',
      desc: '',
      args: [],
    );
  }

  /// `The max price`
  String get hintTextInputMaxPrice {
    return Intl.message(
      'The max price',
      name: 'hintTextInputMaxPrice',
      desc: '',
      args: [],
    );
  }

  /// `Please input price`
  String get hintTextInputPrice {
    return Intl.message(
      'Please input price',
      name: 'hintTextInputPrice',
      desc: '',
      args: [],
    );
  }

  /// `Page initialization error`
  String get pageInitError {
    return Intl.message(
      'Page initialization error',
      name: 'pageInitError',
      desc: '',
      args: [],
    );
  }

  /// `Trade items`
  String get ornamentsTransaction {
    return Intl.message(
      'Trade items',
      name: 'ornamentsTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Order type`
  String get orderType {
    return Intl.message(
      'Order type',
      name: 'orderType',
      desc: '',
      args: [],
    );
  }

  /// `Order number`
  String get orderNumber {
    return Intl.message(
      'Order number',
      name: 'orderNumber',
      desc: '',
      args: [],
    );
  }

  /// `Order time`
  String get orderTime {
    return Intl.message(
      'Order time',
      name: 'orderTime',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get copy {
    return Intl.message(
      'Copy',
      name: 'copy',
      desc: '',
      args: [],
    );
  }

  /// `Copy successfully`
  String get copySuc {
    return Intl.message(
      'Copy successfully',
      name: 'copySuc',
      desc: '',
      args: [],
    );
  }

  /// `Copy failed`
  String get copyFail {
    return Intl.message(
      'Copy failed',
      name: 'copyFail',
      desc: '',
      args: [],
    );
  }

  /// `Buy price`
  String get buyPrice {
    return Intl.message(
      'Buy price',
      name: 'buyPrice',
      desc: '',
      args: [],
    );
  }

  /// `Real income`
  String get realIncome {
    return Intl.message(
      'Real income',
      name: 'realIncome',
      desc: '',
      args: [],
    );
  }

  /// `Payment methods`
  String get payType {
    return Intl.message(
      'Payment methods',
      name: 'payType',
      desc: '',
      args: [],
    );
  }

  /// `Trade successfully`
  String get tradeSuc {
    return Intl.message(
      'Trade successfully',
      name: 'tradeSuc',
      desc: '',
      args: [],
    );
  }

  /// `Trade end`
  String get tradeEnd {
    return Intl.message(
      'Trade end',
      name: 'tradeEnd',
      desc: '',
      args: [],
    );
  }

  /// `Purchase price`
  String get wantPrice {
    return Intl.message(
      'Purchase price',
      name: 'wantPrice',
      desc: '',
      args: [],
    );
  }

  /// `On sale in Steam`
  String get fromSteamRelease {
    return Intl.message(
      'On sale in Steam',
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

  /// `Total count`
  String get pieceNumber {
    return Intl.message(
      'Total count',
      name: 'pieceNumber',
      desc: '',
      args: [],
    );
  }

  /// `Values`
  String get estimatePrice {
    return Intl.message(
      'Values',
      name: 'estimatePrice',
      desc: '',
      args: [],
    );
  }

  /// `Default sort`
  String get filterSortDefault {
    return Intl.message(
      'Default sort',
      name: 'filterSortDefault',
      desc: '',
      args: [],
    );
  }

  /// `Latest`
  String get filterSortLastedRelease {
    return Intl.message(
      'Latest',
      name: 'filterSortLastedRelease',
      desc: '',
      args: [],
    );
  }

  /// `Lowest price`
  String get filterSortPriceAscending {
    return Intl.message(
      'Lowest price',
      name: 'filterSortPriceAscending',
      desc: '',
      args: [],
    );
  }

  /// `Highest price`
  String get filterSortPriceDescending {
    return Intl.message(
      'Highest price',
      name: 'filterSortPriceDescending',
      desc: '',
      args: [],
    );
  }

  /// `Highest float`
  String get filterSortAbrasionAscending {
    return Intl.message(
      'Highest float',
      name: 'filterSortAbrasionAscending',
      desc: '',
      args: [],
    );
  }

  /// `Lowest float`
  String get filterSortAbrasionDescending {
    return Intl.message(
      'Lowest float',
      name: 'filterSortAbrasionDescending',
      desc: '',
      args: [],
    );
  }

  /// `Store status`
  String get storeStatus {
    return Intl.message(
      'Store status',
      name: 'storeStatus',
      desc: '',
      args: [],
    );
  }

  /// `Online`
  String get onLine {
    return Intl.message(
      'Online',
      name: 'onLine',
      desc: '',
      args: [],
    );
  }

  /// `Offline`
  String get offLine {
    return Intl.message(
      'Offline',
      name: 'offLine',
      desc: '',
      args: [],
    );
  }

  /// `List of items`
  String get ornamentsCatalogue {
    return Intl.message(
      'List of items',
      name: 'ornamentsCatalogue',
      desc: '',
      args: [],
    );
  }

  /// `Hot recommend`
  String get hotRecommend {
    return Intl.message(
      'Hot recommend',
      name: 'hotRecommend',
      desc: '',
      args: [],
    );
  }

  /// `Find the hot items`
  String get hotRecommendTitle {
    return Intl.message(
      'Find the hot items',
      name: 'hotRecommendTitle',
      desc: '',
      args: [],
    );
  }

  /// `Selection of items`
  String get carefullyOrnaments {
    return Intl.message(
      'Selection of items',
      name: 'carefullyOrnaments',
      desc: '',
      args: [],
    );
  }

  /// `Item screening`
  String get carefullyOrnamentsTitle {
    return Intl.message(
      'Item screening',
      name: 'carefullyOrnamentsTitle',
      desc: '',
      args: [],
    );
  }

  /// `More`
  String get more {
    return Intl.message(
      'More',
      name: 'more',
      desc: '',
      args: [],
    );
  }

  /// `Suggested price`
  String get referencePrice {
    return Intl.message(
      'Suggested price',
      name: 'referencePrice',
      desc: '',
      args: [],
    );
  }

  /// `Current selling`
  String get currentSelling {
    return Intl.message(
      'Current selling',
      name: 'currentSelling',
      desc: '',
      args: [],
    );
  }

  /// `Current purchase order`
  String get currentWanting {
    return Intl.message(
      'Current purchase order',
      name: 'currentWanting',
      desc: '',
      args: [],
    );
  }

  /// `I want to purchase`
  String get wantToBuy {
    return Intl.message(
      'I want to purchase',
      name: 'wantToBuy',
      desc: '',
      args: [],
    );
  }

  /// `Historical trend`
  String get commonBtnTitleHistoricalTrend {
    return Intl.message(
      'Historical trend',
      name: 'commonBtnTitleHistoricalTrend',
      desc: '',
      args: [],
    );
  }

  /// `Deal history`
  String get commonBtnTitleDealHistory {
    return Intl.message(
      'Deal history',
      name: 'commonBtnTitleDealHistory',
      desc: '',
      args: [],
    );
  }

  /// `Change the price`
  String get commonBtnTitleChangePrice {
    return Intl.message(
      'Change the price',
      name: 'commonBtnTitleChangePrice',
      desc: '',
      args: [],
    );
  }

  /// `Supply`
  String get commonBtnTitleSupply {
    return Intl.message(
      'Supply',
      name: 'commonBtnTitleSupply',
      desc: '',
      args: [],
    );
  }

  /// `Termination`
  String get commonBtnTitleTermination {
    return Intl.message(
      'Termination',
      name: 'commonBtnTitleTermination',
      desc: '',
      args: [],
    );
  }

  /// `Termination of purchase`
  String get terminationWant {
    return Intl.message(
      'Termination of purchase',
      name: 'terminationWant',
      desc: '',
      args: [],
    );
  }

  /// `Estimated unfrozen balance:`
  String get estimatedUnfreezingBalance {
    return Intl.message(
      'Estimated unfrozen balance:',
      name: 'estimatedUnfreezingBalance',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Termination`
  String get confirmTermination {
    return Intl.message(
      'Confirm Termination',
      name: 'confirmTermination',
      desc: '',
      args: [],
    );
  }

  /// `The purchase offer has been terminated and the balance unfrozen.`
  String get wantHadEndBalanceHadThaw {
    return Intl.message(
      'The purchase offer has been terminated and the balance unfrozen.',
      name: 'wantHadEndBalanceHadThaw',
      desc: '',
      args: [],
    );
  }

  /// `The current item purchase order is in progress and cannot be terminated. Please hold off until the order is completed.`
  String get hadWantingNoNewWanting {
    return Intl.message(
      'The current item purchase order is in progress and cannot be terminated. Please hold off until the order is completed.',
      name: 'hadWantingNoNewWanting',
      desc: '',
      args: [],
    );
  }

  /// `Check purchase order`
  String get lookWant {
    return Intl.message(
      'Check purchase order',
      name: 'lookWant',
      desc: '',
      args: [],
    );
  }

  /// `Return`
  String get commonBtnTitleBack {
    return Intl.message(
      'Return',
      name: 'commonBtnTitleBack',
      desc: '',
      args: [],
    );
  }

  /// `Total purchase {param1} pieces, completed {param2} pieces, terminate order or not?`
  String endWantingToolTips(Object param1, Object param2) {
    return Intl.message(
      'Total purchase $param1 pieces, completed $param2 pieces, terminate order or not?',
      name: 'endWantingToolTips',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `Current highest`
  String get currentHighest {
    return Intl.message(
      'Current highest',
      name: 'currentHighest',
      desc: '',
      args: [],
    );
  }

  /// `Wants supply`
  String get wantSupply {
    return Intl.message(
      'Wants supply',
      name: 'wantSupply',
      desc: '',
      args: [],
    );
  }

  /// `My inventory`
  String get myInventory {
    return Intl.message(
      'My inventory',
      name: 'myInventory',
      desc: '',
      args: [],
    );
  }

  /// `Supply, send offer`
  String get supplyAndSendOffer {
    return Intl.message(
      'Supply, send offer',
      name: 'supplyAndSendOffer',
      desc: '',
      args: [],
    );
  }

  /// `Number`
  String get number {
    return Intl.message(
      'Number',
      name: 'number',
      desc: '',
      args: [],
    );
  }

  /// `Service charge`
  String get serviceCharge {
    return Intl.message(
      'Service charge',
      name: 'serviceCharge',
      desc: '',
      args: [],
    );
  }

  /// `Confirm supply`
  String get confirmProvide {
    return Intl.message(
      'Confirm supply',
      name: 'confirmProvide',
      desc: '',
      args: [],
    );
  }

  /// `Please go to the Sale Record to find out why the order failed.`
  String get toSellOrderLookFailReason {
    return Intl.message(
      'Please go to the Sale Record to find out why the order failed.',
      name: 'toSellOrderLookFailReason',
      desc: '',
      args: [],
    );
  }

  /// `To check the order`
  String get lookOrder {
    return Intl.message(
      'To check the order',
      name: 'lookOrder',
      desc: '',
      args: [],
    );
  }

  /// `Go to the Steam token to confirm`
  String get toSteamConfirm {
    return Intl.message(
      'Go to the Steam token to confirm',
      name: 'toSteamConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Offer sent successfully, you need to go to the Steam token within 30 minutes to confirm, otherwise your supply rights will be cancelled.`
  String get sendSucAndThirtyMinutesToConfirm {
    return Intl.message(
      'Offer sent successfully, you need to go to the Steam token within 30 minutes to confirm, otherwise your supply rights will be cancelled.',
      name: 'sendSucAndThirtyMinutesToConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Pay attention to check the buyer's Steam information, after confirmation, please wait for the buyer to accept the offer`
  String get checkBuyerMsgAndWaitBuyerReceive {
    return Intl.message(
      'Pay attention to check the buyer\'s Steam information, after confirmation, please wait for the buyer to accept the offer',
      name: 'checkBuyerMsgAndWaitBuyerReceive',
      desc: '',
      args: [],
    );
  }

  /// `Date of joining Steam:`
  String get otherPartyJoinSteamTime {
    return Intl.message(
      'Date of joining Steam:',
      name: 'otherPartyJoinSteamTime',
      desc: '',
      args: [],
    );
  }

  /// `Recently`
  String get recently {
    return Intl.message(
      'Recently',
      name: 'recently',
      desc: '',
      args: [],
    );
  }

  /// `Day`
  String get day {
    return Intl.message(
      'Day',
      name: 'day',
      desc: '',
      args: [],
    );
  }

  /// `The min price`
  String get minPrice {
    return Intl.message(
      'The min price',
      name: 'minPrice',
      desc: '',
      args: [],
    );
  }

  /// `The max price`
  String get maxPrice {
    return Intl.message(
      'The max price',
      name: 'maxPrice',
      desc: '',
      args: [],
    );
  }

  /// `Purchase unit price`
  String get wantUnitPrice {
    return Intl.message(
      'Purchase unit price',
      name: 'wantUnitPrice',
      desc: '',
      args: [],
    );
  }

  /// `Purchase number`
  String get wantNum {
    return Intl.message(
      'Purchase number',
      name: 'wantNum',
      desc: '',
      args: [],
    );
  }

  /// `Purchase instructions`
  String get wantInstructions {
    return Intl.message(
      'Purchase instructions',
      name: 'wantInstructions',
      desc: '',
      args: [],
    );
  }

  /// `1. After the seller has initiated the supply offer, you (the purchaser) shall accept the offer within {time}.`
  String wantNoticeFirst(Object time) {
    return Intl.message(
      '1. After the seller has initiated the supply offer, you (the purchaser) shall accept the offer within $time.',
      name: 'wantNoticeFirst',
      desc: '',
      args: [time],
    );
  }

  /// `Otherwise deduct 2% of the purchase amount to the seller as compensation.`
  String get wantNoticeFirstSuffix {
    return Intl.message(
      'Otherwise deduct 2% of the purchase amount to the seller as compensation.',
      name: 'wantNoticeFirstSuffix',
      desc: '',
      args: [],
    );
  }

  /// `2. Please do not modify or cancel the offer, which will result in permanent blocking of the purchase function.`
  String get wantNoticeSecond {
    return Intl.message(
      '2. Please do not modify or cancel the offer, which will result in permanent blocking of the purchase function.',
      name: 'wantNoticeSecond',
      desc: '',
      args: [],
    );
  }

  /// `3. Please use the purchase function reasonably and avoid frequent purchase initiation and cancellation`
  String get wantNoticeThird {
    return Intl.message(
      '3. Please use the purchase function reasonably and avoid frequent purchase initiation and cancellation',
      name: 'wantNoticeThird',
      desc: '',
      args: [],
    );
  }

  /// `Create purchase order successfully`
  String get createWantResultToast {
    return Intl.message(
      'Create purchase order successfully',
      name: 'createWantResultToast',
      desc: '',
      args: [],
    );
  }

  /// `Purchasing order`
  String get wanting {
    return Intl.message(
      'Purchasing order',
      name: 'wanting',
      desc: '',
      args: [],
    );
  }

  /// `Purchase order list`
  String get wantRecords {
    return Intl.message(
      'Purchase order list',
      name: 'wantRecords',
      desc: '',
      args: [],
    );
  }

  /// `Launch a purchase order`
  String get wantLaunch {
    return Intl.message(
      'Launch a purchase order',
      name: 'wantLaunch',
      desc: '',
      args: [],
    );
  }

  /// `Items, frozen amount`
  String get wantFrozenAmount {
    return Intl.message(
      'Items, frozen amount',
      name: 'wantFrozenAmount',
      desc: '',
      args: [],
    );
  }

  /// `Invalid purchase order`
  String get invalidWant {
    return Intl.message(
      'Invalid purchase order',
      name: 'invalidWant',
      desc: '',
      args: [],
    );
  }

  /// `Refunded - 2% compensation to supplier`
  String get wantStopCompensateProvide {
    return Intl.message(
      'Refunded - 2% compensation to supplier',
      name: 'wantStopCompensateProvide',
      desc: '',
      args: [],
    );
  }

  /// `Delivery failure`
  String get sendError {
    return Intl.message(
      'Delivery failure',
      name: 'sendError',
      desc: '',
      args: [],
    );
  }

  /// `Make a payment`
  String get payment {
    return Intl.message(
      'Make a payment',
      name: 'payment',
      desc: '',
      args: [],
    );
  }

  /// `After payment successfully, please send Steam offer within 5 minutes, the seller will ship the items within {time}`
  String buyPaymentNotice(Object time) {
    return Intl.message(
      'After payment successfully, please send Steam offer within 5 minutes, the seller will ship the items within $time',
      name: 'buyPaymentNotice',
      desc: '',
      args: [time],
    );
  }

  /// `Include non-withdrawal balance`
  String get includeNonWithdrawalBalance {
    return Intl.message(
      'Include non-withdrawal balance',
      name: 'includeNonWithdrawalBalance',
      desc: '',
      args: [],
    );
  }

  /// `Pay`
  String get pay {
    return Intl.message(
      'Pay',
      name: 'pay',
      desc: '',
      args: [],
    );
  }

  /// `Payment Successful`
  String get paymentSuccessful {
    return Intl.message(
      'Payment Successful',
      name: 'paymentSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Send an offer to the seller, and once the seller accepts the offer, the item goes directly to your Steam inventory, with no need to confirm it and retrieval.`
  String get paySucSendOfferNotice {
    return Intl.message(
      'Send an offer to the seller, and once the seller accepts the offer, the item goes directly to your Steam inventory, with no need to confirm it and retrieval.',
      name: 'paySucSendOfferNotice',
      desc: '',
      args: [],
    );
  }

  /// `Send offer`
  String get sendOffer {
    return Intl.message(
      'Send offer',
      name: 'sendOffer',
      desc: '',
      args: [],
    );
  }

  /// `Offer sent`
  String get sendOfferSuc {
    return Intl.message(
      'Offer sent',
      name: 'sendOfferSuc',
      desc: '',
      args: [],
    );
  }

  /// `Please wait for the seller's response to the offer, and there is no need to confirm it later.`
  String get sendOfferSucNotice {
    return Intl.message(
      'Please wait for the seller\'s response to the offer, and there is no need to confirm it later.',
      name: 'sendOfferSucNotice',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message(
      'Close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `Confirm offer`
  String get confirmOffer {
    return Intl.message(
      'Confirm offer',
      name: 'confirmOffer',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get other {
    return Intl.message(
      'Other',
      name: 'other',
      desc: '',
      args: [],
    );
  }

  /// `Confirm the purchase order`
  String get confirmWant {
    return Intl.message(
      'Confirm the purchase order',
      name: 'confirmWant',
      desc: '',
      args: [],
    );
  }

  /// `Release for purchase successful`
  String get releaseWantSuc {
    return Intl.message(
      'Release for purchase successful',
      name: 'releaseWantSuc',
      desc: '',
      args: [],
    );
  }

  /// `The min sell price`
  String get minSellPrice {
    return Intl.message(
      'The min sell price',
      name: 'minSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `The max purchase order price`
  String get maxWantPrice {
    return Intl.message(
      'The max purchase order price',
      name: 'maxWantPrice',
      desc: '',
      args: [],
    );
  }

  /// `Items on sale`
  String get goodsToTheShelves {
    return Intl.message(
      'Items on sale',
      name: 'goodsToTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `On sale`
  String get toTheShelves {
    return Intl.message(
      'On sale',
      name: 'toTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `On sale confirm`
  String get toTheShelvesConfirm {
    return Intl.message(
      'On sale confirm',
      name: 'toTheShelvesConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Off sale`
  String get downTheShelves {
    return Intl.message(
      'Off sale',
      name: 'downTheShelves',
      desc: '',
      args: [],
    );
  }

  /// `Off sale confirm`
  String get downTheShelvesConfirm {
    return Intl.message(
      'Off sale confirm',
      name: 'downTheShelvesConfirm',
      desc: '',
      args: [],
    );
  }

  /// `One key to fix the price`
  String get oneKeyFixPrice {
    return Intl.message(
      'One key to fix the price',
      name: 'oneKeyFixPrice',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm all prices`
  String get pleaseConfirmAllPrice {
    return Intl.message(
      'Please confirm all prices',
      name: 'pleaseConfirmAllPrice',
      desc: '',
      args: [],
    );
  }

  /// `{param1} pieces successfully on sale, {param2} pieces failed`
  String toTheShelvesResultNumberNotice(Object param1, Object param2) {
    return Intl.message(
      '$param1 pieces successfully on sale, $param2 pieces failed',
      name: 'toTheShelvesResultNumberNotice',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `Items to change price`
  String get goodsChangePrice {
    return Intl.message(
      'Items to change price',
      name: 'goodsChangePrice',
      desc: '',
      args: [],
    );
  }

  /// `Confirm the change of price`
  String get confirmChangePrice {
    return Intl.message(
      'Confirm the change of price',
      name: 'confirmChangePrice',
      desc: '',
      args: [],
    );
  }

  /// `Successful price change {param1} piece, failed {param2} piece`
  String changePriceResultNumberNotice(Object param1, Object param2) {
    return Intl.message(
      'Successful price change $param1 piece, failed $param2 piece',
      name: 'changePriceResultNumberNotice',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `{param1} successfully removed, {param2} failed`
  String successDownTheShelvesResultNumberNotice(Object param1, Object param2) {
    return Intl.message(
      '$param1 successfully removed, $param2 failed',
      name: 'successDownTheShelvesResultNumberNotice',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `Confirm to off sale the selected item ? (total {param1})`
  String confirmDownTheShelvesSelectedGoods(Object param1) {
    return Intl.message(
      'Confirm to off sale the selected item ? (total $param1)',
      name: 'confirmDownTheShelvesSelectedGoods',
      desc: '',
      args: [param1],
    );
  }

  /// `Please select the items you want to off sale`
  String get selectDownTheShelvesGoods {
    return Intl.message(
      'Please select the items you want to off sale',
      name: 'selectDownTheShelvesGoods',
      desc: '',
      args: [],
    );
  }

  /// `Please select the item whose price you want to modify the price.`
  String get selectNeedChangePriceGoods {
    return Intl.message(
      'Please select the item whose price you want to modify the price.',
      name: 'selectNeedChangePriceGoods',
      desc: '',
      args: [],
    );
  }

  /// `Select all`
  String get allSelect {
    return Intl.message(
      'Select all',
      name: 'allSelect',
      desc: '',
      args: [],
    );
  }

  /// `Preliminary earnings`
  String get preIncome {
    return Intl.message(
      'Preliminary earnings',
      name: 'preIncome',
      desc: '',
      args: [],
    );
  }

  /// `On sale`
  String get sellingThird {
    return Intl.message(
      'On sale',
      name: 'sellingThird',
      desc: '',
      args: [],
    );
  }

  /// `Steam information is incomplete`
  String get steamIncompleteInformation {
    return Intl.message(
      'Steam information is incomplete',
      name: 'steamIncompleteInformation',
      desc: '',
      args: [],
    );
  }

  /// `Complete Steam information`
  String get steamPerfectInformation {
    return Intl.message(
      'Complete Steam information',
      name: 'steamPerfectInformation',
      desc: '',
      args: [],
    );
  }

  /// `Search history`
  String get searchHistory {
    return Intl.message(
      'Search history',
      name: 'searchHistory',
      desc: '',
      args: [],
    );
  }

  /// `Exteriorvalue: {code}`
  String webAbrasion(Object code) {
    return Intl.message(
      'Exteriorvalue: $code',
      name: 'webAbrasion',
      desc: '',
      args: [code],
    );
  }

  /// `Baht`
  String get monetaryUnit {
    return Intl.message(
      'Baht',
      name: 'monetaryUnit',
      desc: '',
      args: [],
    );
  }

  /// `Please select the items to be supplied`
  String get selectSupplyGoods {
    return Intl.message(
      'Please select the items to be supplied',
      name: 'selectSupplyGoods',
      desc: '',
      args: [],
    );
  }

  /// `No longer valid`
  String get hadInvalid {
    return Intl.message(
      'No longer valid',
      name: 'hadInvalid',
      desc: '',
      args: [],
    );
  }

  /// `SIGN IN / SING UP`
  String get loginOrRegister {
    return Intl.message(
      'SIGN IN / SING UP',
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

  /// `CS2GO  process of trading`
  String get transactionProcessCS2GO {
    return Intl.message(
      'CS2GO  process of trading',
      name: 'transactionProcessCS2GO',
      desc: '',
      args: [],
    );
  }

  /// `Basic process of trading`
  String get transactionBasicProcess {
    return Intl.message(
      'Basic process of trading',
      name: 'transactionBasicProcess',
      desc: '',
      args: [],
    );
  }

  /// `1. Sellers are listed to Steam inventory;`
  String get transactionProcessInfoFirst {
    return Intl.message(
      '1. Sellers are listed to Steam inventory;',
      name: 'transactionProcessInfoFirst',
      desc: '',
      args: [],
    );
  }

  /// `2. Buyers pay to CS2GO;`
  String get transactionProcessInfoSecond {
    return Intl.message(
      '2. Buyers pay to CS2GO;',
      name: 'transactionProcessInfoSecond',
      desc: '',
      args: [],
    );
  }

  /// `3. The buyer sends the Steam transaction offer to the seller in CS2GO App;`
  String get transactionProcessInfoThird {
    return Intl.message(
      '3. The buyer sends the Steam transaction offer to the seller in CS2GO App;',
      name: 'transactionProcessInfoThird',
      desc: '',
      args: [],
    );
  }

  /// `4. The selling price responds to the transaction offer, the items arrive at the buyer's inventory, CS2GO makes payment to the seller, and the transaction is completed.`
  String get transactionProcessInfoFourth {
    return Intl.message(
      '4. The selling price responds to the transaction offer, the items arrive at the buyer\'s inventory, CS2GO makes payment to the seller, and the transaction is completed.',
      name: 'transactionProcessInfoFourth',
      desc: '',
      args: [],
    );
  }

  /// `Continue to learn`
  String get continueLearning {
    return Intl.message(
      'Continue to learn',
      name: 'continueLearning',
      desc: '',
      args: [],
    );
  }

  /// `Quick selling process`
  String get quickSellProcess {
    return Intl.message(
      'Quick selling process',
      name: 'quickSellProcess',
      desc: '',
      args: [],
    );
  }

  /// `1. Buyers publish purchase information;`
  String get quickSellProcessInfoFirst {
    return Intl.message(
      '1. Buyers publish purchase information;',
      name: 'quickSellProcessInfoFirst',
      desc: '',
      args: [],
    );
  }

  /// `2. CS2GO freezes the balance of the buyer's purchase value`
  String get quickSellProcessInfoSecond {
    return Intl.message(
      '2. CS2GO freezes the balance of the buyer\'s purchase value',
      name: 'quickSellProcessInfoSecond',
      desc: '',
      args: [],
    );
  }

  /// `3. The seller sends the Steam trade offer to the buyer in CS2GO APP;`
  String get quickSellProcessInfoThird {
    return Intl.message(
      '3. The seller sends the Steam trade offer to the buyer in CS2GO APP;',
      name: 'quickSellProcessInfoThird',
      desc: '',
      args: [],
    );
  }

  /// `4. The buyer responds to the transaction offer, the items arrive at the buyer's inventory, CS2GO makes payment to the seller, and the transaction is completed.`
  String get quickSellProcessInfoFourth {
    return Intl.message(
      '4. The buyer responds to the transaction offer, the items arrive at the buyer\'s inventory, CS2GO makes payment to the seller, and the transaction is completed.',
      name: 'quickSellProcessInfoFourth',
      desc: '',
      args: [],
    );
  }

  /// `I see`
  String get iSee {
    return Intl.message(
      'I see',
      name: 'iSee',
      desc: '',
      args: [],
    );
  }

  /// `Go back to previous step`
  String get backToPreviousStep {
    return Intl.message(
      'Go back to previous step',
      name: 'backToPreviousStep',
      desc: '',
      args: [],
    );
  }

  /// `Please select the items you want to stock`
  String get selectGoodsToSell {
    return Intl.message(
      'Please select the items you want to stock',
      name: 'selectGoodsToSell',
      desc: '',
      args: [],
    );
  }

  /// `This item cannot be traded`
  String get goodsUnavailable {
    return Intl.message(
      'This item cannot be traded',
      name: 'goodsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `This item is on the shelf`
  String get goodsSelling {
    return Intl.message(
      'This item is on the shelf',
      name: 'goodsSelling',
      desc: '',
      args: [],
    );
  }

  /// `The items is cooling`
  String get goodsCDing {
    return Intl.message(
      'The items is cooling',
      name: 'goodsCDing',
      desc: '',
      args: [],
    );
  }

  /// `Please complete the following Settings before trading`
  String get pleaseFinishSetBeforeTransaction {
    return Intl.message(
      'Please complete the following Settings before trading',
      name: 'pleaseFinishSetBeforeTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Steam Inventory visible`
  String get inventoryDisclosureSteam {
    return Intl.message(
      'Steam Inventory visible',
      name: 'inventoryDisclosureSteam',
      desc: '',
      args: [],
    );
  }

  /// `Published`
  String get published {
    return Intl.message(
      'Published',
      name: 'published',
      desc: '',
      args: [],
    );
  }

  /// `Unpublished`
  String get unpublished {
    return Intl.message(
      'Unpublished',
      name: 'unpublished',
      desc: '',
      args: [],
    );
  }

  /// `Steam trade links.`
  String get tradeUrlSteam {
    return Intl.message(
      'Steam trade links.',
      name: 'tradeUrlSteam',
      desc: '',
      args: [],
    );
  }

  /// `The seller is required to disclose inventory and provide Steam API KEY for trade offer detection. API KEY can query and cancel trade offers, but cannot create and accept offers.`
  String get getApiKeyReasonTips {
    return Intl.message(
      'The seller is required to disclose inventory and provide Steam API KEY for trade offer detection. API KEY can query and cancel trade offers, but cannot create and accept offers.',
      name: 'getApiKeyReasonTips',
      desc: '',
      args: [],
    );
  }

  /// `1. If you haven't created an API KEY before, click Get and go to Settings ($5 recharge required with Steam Marketplace).`
  String get getSteamInfoRemindFirst {
    return Intl.message(
      '1. If you haven\'t created an API KEY before, click Get and go to Settings (\$5 recharge required with Steam Marketplace).',
      name: 'getSteamInfoRemindFirst',
      desc: '',
      args: [],
    );
  }

  /// `2. The Steam account must be bound with a token for more than 7 days`
  String get getSteamInfoRemindSecond {
    return Intl.message(
      '2. The Steam account must be bound with a token for more than 7 days',
      name: 'getSteamInfoRemindSecond',
      desc: '',
      args: [],
    );
  }

  /// `Please also pay attention not to click on the links of other sites, to prevent the API KEY from being hijacked`
  String get getSteamInfoRemindHighlight {
    return Intl.message(
      'Please also pay attention not to click on the links of other sites, to prevent the API KEY from being hijacked',
      name: 'getSteamInfoRemindHighlight',
      desc: '',
      args: [],
    );
  }

  /// `One key set`
  String get oneKeySet {
    return Intl.message(
      'One key set',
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

  /// `Skip`
  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Steam Registration Time:`
  String get registrationTimeSteam {
    return Intl.message(
      'Steam Registration Time:',
      name: 'registrationTimeSteam',
      desc: '',
      args: [],
    );
  }

  /// `Normal trading`
  String get normalTransaction {
    return Intl.message(
      'Normal trading',
      name: 'normalTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Can't be traded`
  String get noneTransaction {
    return Intl.message(
      'Can\'t be traded',
      name: 'noneTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Go to get`
  String get goToGet {
    return Intl.message(
      'Go to get',
      name: 'goToGet',
      desc: '',
      args: [],
    );
  }

  /// `To the public`
  String get goToPublic {
    return Intl.message(
      'To the public',
      name: 'goToPublic',
      desc: '',
      args: [],
    );
  }

  /// `Setting public`
  String get settingPublic {
    return Intl.message(
      'Setting public',
      name: 'settingPublic',
      desc: '',
      args: [],
    );
  }

  /// `Obtain`
  String get obtain {
    return Intl.message(
      'Obtain',
      name: 'obtain',
      desc: '',
      args: [],
    );
  }

  /// `Having problems binding to Steam? Please go to "Help Center" "Problem Feedback" for feedback`
  String get bindSteamHadProblemRemind {
    return Intl.message(
      'Having problems binding to Steam? Please go to "Help Center" "Problem Feedback" for feedback',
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

  /// `Inventory is not public, please set manually`
  String get inventoryNotDisclosedManualSetting {
    return Intl.message(
      'Inventory is not public, please set manually',
      name: 'inventoryNotDisclosedManualSetting',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get, please try again.`
  String get failedToGetPleaseTryAgain {
    return Intl.message(
      'Failed to get, please try again.',
      name: 'failedToGetPleaseTryAgain',
      desc: '',
      args: [],
    );
  }

  /// `The account is abnormal. Please contact customer service`
  String get accountExceptionContactCustomerService {
    return Intl.message(
      'The account is abnormal. Please contact customer service',
      name: 'accountExceptionContactCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `The API KEY is not set. Set it manually`
  String get pleaseManualSettingAPIKey {
    return Intl.message(
      'The API KEY is not set. Set it manually',
      name: 'pleaseManualSettingAPIKey',
      desc: '',
      args: [],
    );
  }

  /// `The trade offer is being checked, please wait`
  String get pleaseWaitOfferCheck {
    return Intl.message(
      'The trade offer is being checked, please wait',
      name: 'pleaseWaitOfferCheck',
      desc: '',
      args: [],
    );
  }

  /// `Steam login invalid`
  String get needVerify {
    return Intl.message(
      'Steam login invalid',
      name: 'needVerify',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam login is invalid, please log in again`
  String get needVerifyYourSteamAccount {
    return Intl.message(
      'Your Steam login is invalid, please log in again',
      name: 'needVerifyYourSteamAccount',
      desc: '',
      args: [],
    );
  }

  /// `Go to login`
  String get goLogin {
    return Intl.message(
      'Go to login',
      name: 'goLogin',
      desc: '',
      args: [],
    );
  }

  /// `History Of Transactions`
  String get flowDetails {
    return Intl.message(
      'History Of Transactions',
      name: 'flowDetails',
      desc: '',
      args: [],
    );
  }

  /// `Selling`
  String get sellingGoods {
    return Intl.message(
      'Selling',
      name: 'sellingGoods',
      desc: '',
      args: [],
    );
  }

  /// `Items store`
  String get weaponMall {
    return Intl.message(
      'Items store',
      name: 'weaponMall',
      desc: '',
      args: [],
    );
  }

  /// `Steam cannot trade/no token is bound, unable to open the shop`
  String get steamUnableToTradeShowMsg {
    return Intl.message(
      'Steam cannot trade/no token is bound, unable to open the shop',
      name: 'steamUnableToTradeShowMsg',
      desc: '',
      args: [],
    );
  }

  /// `Setting Steam`
  String get steamConfig {
    return Intl.message(
      'Setting Steam',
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

  /// `We detected that your account has been violated and the supply function has been blocked. Please try again later`
  String get accountViolationRemindMsg {
    return Intl.message(
      'We detected that your account has been violated and the supply function has been blocked. Please try again later',
      name: 'accountViolationRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `Supply banned`
  String get supplyViolation {
    return Intl.message(
      'Supply banned',
      name: 'supplyViolation',
      desc: '',
      args: [],
    );
  }

  /// `Go to the Helps`
  String get lookHelps {
    return Intl.message(
      'Go to the Helps',
      name: 'lookHelps',
      desc: '',
      args: [],
    );
  }

  /// `The unit price`
  String get unitPrice {
    return Intl.message(
      'The unit price',
      name: 'unitPrice',
      desc: '',
      args: [],
    );
  }

  /// `Wanted total price`
  String get wantTotalPrice {
    return Intl.message(
      'Wanted total price',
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

  /// `Privacy agreement`
  String get privacyAgreement {
    return Intl.message(
      'Privacy agreement',
      name: 'privacyAgreement',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Cookies`
  String get cookieClause {
    return Intl.message(
      'Terms of Cookies',
      name: 'cookieClause',
      desc: '',
      args: [],
    );
  }

  /// `Account information`
  String get accountMsg {
    return Intl.message(
      'Account information',
      name: 'accountMsg',
      desc: '',
      args: [],
    );
  }

  /// `Offer assistant`
  String get quotationAssistant {
    return Intl.message(
      'Offer assistant',
      name: 'quotationAssistant',
      desc: '',
      args: [],
    );
  }

  /// `Please check the Steam information for delivery and receipt!!`
  String get quotationAssistantRemindMsg {
    return Intl.message(
      'Please check the Steam information for delivery and receipt!!',
      name: 'quotationAssistantRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `Will be used to inform you of your account number and transaction information`
  String get bindPhoneRemindMsg {
    return Intl.message(
      'Will be used to inform you of your account number and transaction information',
      name: 'bindPhoneRemindMsg',
      desc: '',
      args: [],
    );
  }

  /// `Confirm the binding`
  String get confirmBinding {
    return Intl.message(
      'Confirm the binding',
      name: 'confirmBinding',
      desc: '',
      args: [],
    );
  }

  /// `Verification code`
  String get codeVerification {
    return Intl.message(
      'Verification code',
      name: 'codeVerification',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get Resend {
    return Intl.message(
      'Resend',
      name: 'Resend',
      desc: '',
      args: [],
    );
  }

  /// `Send verification code`
  String get getCodeVerification {
    return Intl.message(
      'Send verification code',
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

  /// `This item can no longer be traded`
  String get goodsUnableToTrade {
    return Intl.message(
      'This item can no longer be traded',
      name: 'goodsUnableToTrade',
      desc: '',
      args: [],
    );
  }

  /// `Account banned`
  String get accountForbidden {
    return Intl.message(
      'Account banned',
      name: 'accountForbidden',
      desc: '',
      args: [],
    );
  }

  /// `Your bound Steam account [{Account}] has been detected to be unavailable for trading. Unable to use the Buy, stock, Purchase, Supply functions`
  String yourAccountForbidden(Object Account) {
    return Intl.message(
      'Your bound Steam account [$Account] has been detected to be unavailable for trading. Unable to use the Buy, stock, Purchase, Supply functions',
      name: 'yourAccountForbidden',
      desc: '',
      args: [Account],
    );
  }

  /// `The purchase was banned`
  String get buyForbidden {
    return Intl.message(
      'The purchase was banned',
      name: 'buyForbidden',
      desc: '',
      args: [],
    );
  }

  /// `It is detected that your account has been violated and the purchase function has been banned. Please try again later`
  String get yourAccountBuyForbidden {
    return Intl.message(
      'It is detected that your account has been violated and the purchase function has been banned. Please try again later',
      name: 'yourAccountBuyForbidden',
      desc: '',
      args: [],
    );
  }

  /// `Upper limit of the inventory`
  String get inventoryFull {
    return Intl.message(
      'Upper limit of the inventory',
      name: 'inventoryFull',
      desc: '',
      args: [],
    );
  }

  /// `Steam csgo stock has reached the upper limit, please clear the stock before making any purchase. (Please go to the items shelf page to refresh the inventory after cleaning)`
  String get csgoInventoryFullPleaseCleanFirst {
    return Intl.message(
      'Steam csgo stock has reached the upper limit, please clear the stock before making any purchase. (Please go to the items shelf page to refresh the inventory after cleaning)',
      name: 'csgoInventoryFullPleaseCleanFirst',
      desc: '',
      args: [],
    );
  }

  /// `There are too many purchase orders. Please try again later.`
  String get tooMuchBuyOrderPleaseTryAgainLater {
    return Intl.message(
      'There are too many purchase orders. Please try again later.',
      name: 'tooMuchBuyOrderPleaseTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `There are too many currently waiting orders to initiate new purchase orders.`
  String get tooMuchOrderWaitingSendTrade {
    return Intl.message(
      'There are too many currently waiting orders to initiate new purchase orders.',
      name: 'tooMuchOrderWaitingSendTrade',
      desc: '',
      args: [],
    );
  }

  /// `There are too many pending purchase orders to initiate new purchase orders.`
  String get tooMuchOrderWaitingPay {
    return Intl.message(
      'There are too many pending purchase orders to initiate new purchase orders.',
      name: 'tooMuchOrderWaitingPay',
      desc: '',
      args: [],
    );
  }

  /// `Please go to the buy list to check the reason of order failure, and the payment amount will be returned in the original way.`
  String get pleaseFindReasonInOrderList {
    return Intl.message(
      'Please go to the buy list to check the reason of order failure, and the payment amount will be returned in the original way.',
      name: 'pleaseFindReasonInOrderList',
      desc: '',
      args: [],
    );
  }

  /// `Sending trade offers too often or too many pending trade offers, please try again later.`
  String get sendTradeFrequentlyPleaseTryAgainLater {
    return Intl.message(
      'Sending trade offers too often or too many pending trade offers, please try again later.',
      name: 'sendTradeFrequentlyPleaseTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `Sent trade offer successfully`
  String get sendTradeSuccess {
    return Intl.message(
      'Sent trade offer successfully',
      name: 'sendTradeSuccess',
      desc: '',
      args: [],
    );
  }

  /// `sending trade offer`
  String get sendingTrade {
    return Intl.message(
      'sending trade offer',
      name: 'sendingTrade',
      desc: '',
      args: [],
    );
  }

  /// `Go to buy list to see`
  String get canSeeInBuyList {
    return Intl.message(
      'Go to buy list to see',
      name: 'canSeeInBuyList',
      desc: '',
      args: [],
    );
  }

  /// `Lack of balance`
  String get balanceNotEnough {
    return Intl.message(
      'Lack of balance',
      name: 'balanceNotEnough',
      desc: '',
      args: [],
    );
  }

  /// `Operation failed, the account balance is insufficient, please go to top up.`
  String get operationFailPleaseRecharge {
    return Intl.message(
      'Operation failed, the account balance is insufficient, please go to top up.',
      name: 'operationFailPleaseRecharge',
      desc: '',
      args: [],
    );
  }

  /// `Please complete the Steam information before you start`
  String get pleaseFillSteamBeforeOperation {
    return Intl.message(
      'Please complete the Steam information before you start',
      name: 'pleaseFillSteamBeforeOperation',
      desc: '',
      args: [],
    );
  }

  /// `item is being purchased`
  String get accessoryWanting {
    return Intl.message(
      'item is being purchased',
      name: 'accessoryWanting',
      desc: '',
      args: [],
    );
  }

  /// `There is a maximum of one purchase order for the item. Please terminate before launching a new purchase order.`
  String get accessoryWantingPleaseTerminalIt {
    return Intl.message(
      'There is a maximum of one purchase order for the item. Please terminate before launching a new purchase order.',
      name: 'accessoryWantingPleaseTerminalIt',
      desc: '',
      args: [],
    );
  }

  /// `Failed to terminate the purchase`
  String get terminalWantFail {
    return Intl.message(
      'Failed to terminate the purchase',
      name: 'terminalWantFail',
      desc: '',
      args: [],
    );
  }

  /// `Inventory invisible`
  String get inventoryInvisible {
    return Intl.message(
      'Inventory invisible',
      name: 'inventoryInvisible',
      desc: '',
      args: [],
    );
  }

  /// `It is detected that your Steam inventory is not public, please set it to public first (there is a delay after setting takes effect)`
  String get yourSteamInventoryInvisiblePleaseOpenIt {
    return Intl.message(
      'It is detected that your Steam inventory is not public, please set it to public first (there is a delay after setting takes effect)',
      name: 'yourSteamInventoryInvisiblePleaseOpenIt',
      desc: '',
      args: [],
    );
  }

  /// `Purchase information has expired, please refresh the page`
  String get wantExpirePleaseReload {
    return Intl.message(
      'Purchase information has expired, please refresh the page',
      name: 'wantExpirePleaseReload',
      desc: '',
      args: [],
    );
  }

  /// `Go to the Sale list to see`
  String get canSeeInSellList {
    return Intl.message(
      'Go to the Sale list to see',
      name: 'canSeeInSellList',
      desc: '',
      args: [],
    );
  }

  /// `Shop banned`
  String get shopForbidden {
    return Intl.message(
      'Shop banned',
      name: 'shopForbidden',
      desc: '',
      args: [],
    );
  }

  /// `The store has been closed, the items on sale will not be displayed, and new items cannot be put on sale.`
  String get shopForbiddenGoodsInvisibleAndCannotSell {
    return Intl.message(
      'The store has been closed, the items on sale will not be displayed, and new items cannot be put on sale.',
      name: 'shopForbiddenGoodsInvisibleAndCannotSell',
      desc: '',
      args: [],
    );
  }

  /// `The quantity limit on sale has been exceeded`
  String get sellCountLimited {
    return Intl.message(
      'The quantity limit on sale has been exceeded',
      name: 'sellCountLimited',
      desc: '',
      args: [],
    );
  }

  /// `The store is offline, and the items will not be displayed. Do you want to continue?`
  String get shopOfflineAreYouSureSell {
    return Intl.message(
      'The store is offline, and the items will not be displayed. Do you want to continue?',
      name: 'shopOfflineAreYouSureSell',
      desc: '',
      args: [],
    );
  }

  /// `On sell`
  String get onSelling {
    return Intl.message(
      'On sell',
      name: 'onSelling',
      desc: '',
      args: [],
    );
  }

  /// `Off sale`
  String get deSelling {
    return Intl.message(
      'Off sale',
      name: 'deSelling',
      desc: '',
      args: [],
    );
  }

  /// `After the buyer buys, you need to respond to the offer at {time}`
  String youShouldResponseInTimeAfterBuy(Object time) {
    return Intl.message(
      'After the buyer buys, you need to respond to the offer at $time',
      name: 'youShouldResponseInTimeAfterBuy',
      desc: '',
      args: [time],
    );
  }

  /// `On sell failed`
  String get onSellFail {
    return Intl.message(
      'On sell failed',
      name: 'onSellFail',
      desc: '',
      args: [],
    );
  }

  /// `Off sale failed`
  String get deSellingFail {
    return Intl.message(
      'Off sale failed',
      name: 'deSellingFail',
      desc: '',
      args: [],
    );
  }

  /// `Modify price confirm`
  String get modifyPriceConfirm {
    return Intl.message(
      'Modify price confirm',
      name: 'modifyPriceConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Price modified`
  String get priceModified {
    return Intl.message(
      'Price modified',
      name: 'priceModified',
      desc: '',
      args: [],
    );
  }

  /// `Failure to modify price`
  String get modifyPriceFail {
    return Intl.message(
      'Failure to modify price',
      name: 'modifyPriceFail',
      desc: '',
      args: [],
    );
  }

  /// `Opening a store needs`
  String get openShopNeeds {
    return Intl.message(
      'Opening a store needs',
      name: 'openShopNeeds',
      desc: '',
      args: [],
    );
  }

  /// `Make the Steam inventory visible`
  String get makeSteamInventoryVisible {
    return Intl.message(
      'Make the Steam inventory visible',
      name: 'makeSteamInventoryVisible',
      desc: '',
      args: [],
    );
  }

  /// `Bind to the Steam trade link`
  String get bindSteamTradeLink {
    return Intl.message(
      'Bind to the Steam trade link',
      name: 'bindSteamTradeLink',
      desc: '',
      args: [],
    );
  }

  /// `Bind to the Steam API KEY`
  String get bindSteamApiKey {
    return Intl.message(
      'Bind to the Steam API KEY',
      name: 'bindSteamApiKey',
      desc: '',
      args: [],
    );
  }

  /// `Open the store after updating.`
  String get openShopAfterUpdate {
    return Intl.message(
      'Open the store after updating.',
      name: 'openShopAfterUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Skip Steam Settings`
  String get skipSteamSetting {
    return Intl.message(
      'Skip Steam Settings',
      name: 'skipSteamSetting',
      desc: '',
      args: [],
    );
  }

  /// `Improve Steam information as a prerequisite for trading, which can be continued at the bottom of the "My" page`
  String get tradeAfterFillSteamInfoInMyPageContinue {
    return Intl.message(
      'Improve Steam information as a prerequisite for trading, which can be continued at the bottom of the "My" page',
      name: 'tradeAfterFillSteamInfoInMyPageContinue',
      desc: '',
      args: [],
    );
  }

  /// `Set inventory visible successfully`
  String get openInventoryVisibleSuccess {
    return Intl.message(
      'Set inventory visible successfully',
      name: 'openInventoryVisibleSuccess',
      desc: '',
      args: [],
    );
  }

  /// `The transaction link/API KEy was got successfully.`
  String get tradeLinkApiKeySuccess {
    return Intl.message(
      'The transaction link/API KEy was got successfully.',
      name: 'tradeLinkApiKeySuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get the transaction link/API KEy.`
  String get tradeLinkApiKeyFail {
    return Intl.message(
      'Failed to get the transaction link/API KEy.',
      name: 'tradeLinkApiKeyFail',
      desc: '',
      args: [],
    );
  }

  /// `Failed to set inventory visible`
  String get openInventoryVisibleFail {
    return Intl.message(
      'Failed to set inventory visible',
      name: 'openInventoryVisibleFail',
      desc: '',
      args: [],
    );
  }

  /// `Please set it manually.`
  String get pleaseOperationManual {
    return Intl.message(
      'Please set it manually.',
      name: 'pleaseOperationManual',
      desc: '',
      args: [],
    );
  }

  /// `Unlock date`
  String get openDate {
    return Intl.message(
      'Unlock date',
      name: 'openDate',
      desc: '',
      args: [],
    );
  }

  /// `Go to top up`
  String get goRecharge {
    return Intl.message(
      'Go to top up',
      name: 'goRecharge',
      desc: '',
      args: [],
    );
  }

  /// `Store offline`
  String get shopOffline {
    return Intl.message(
      'Store offline',
      name: 'shopOffline',
      desc: '',
      args: [],
    );
  }

  /// `To continue on sell`
  String get continueOnSell {
    return Intl.message(
      'To continue on sell',
      name: 'continueOnSell',
      desc: '',
      args: [],
    );
  }

  /// `By sign in or sign up you agree to the terms.`
  String get agreementTips {
    return Intl.message(
      'By sign in or sign up you agree to the terms.',
      name: 'agreementTips',
      desc: '',
      args: [],
    );
  }

  /// `And`
  String get and {
    return Intl.message(
      'And',
      name: 'and',
      desc: '',
      args: [],
    );
  }

  /// `Include`
  String get include {
    return Intl.message(
      'Include',
      name: 'include',
      desc: '',
      args: [],
    );
  }

  /// `Purchase details`
  String get purchaseDetails {
    return Intl.message(
      'Purchase details',
      name: 'purchaseDetails',
      desc: '',
      args: [],
    );
  }

  /// `The payment is out of time`
  String get payTimeout {
    return Intl.message(
      'The payment is out of time',
      name: 'payTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Time out for sending trade offer`
  String get sendTradeOfferTimeout {
    return Intl.message(
      'Time out for sending trade offer',
      name: 'sendTradeOfferTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Steam accounts cannot be traded`
  String get steamAccountError {
    return Intl.message(
      'Steam accounts cannot be traded',
      name: 'steamAccountError',
      desc: '',
      args: [],
    );
  }

  /// `The Steam transaction link is invalid`
  String get steamTradeUrlError {
    return Intl.message(
      'The Steam transaction link is invalid',
      name: 'steamTradeUrlError',
      desc: '',
      args: [],
    );
  }

  /// `Steam API key fails`
  String get steamApiKeyError {
    return Intl.message(
      'Steam API key fails',
      name: 'steamApiKeyError',
      desc: '',
      args: [],
    );
  }

  /// `Steam inventory do not exist`
  String get steamInventoryNotExists {
    return Intl.message(
      'Steam inventory do not exist',
      name: 'steamInventoryNotExists',
      desc: '',
      args: [],
    );
  }

  /// `Steam stock is not publicly available`
  String get steamInventoryPrivate {
    return Intl.message(
      'Steam stock is not publicly available',
      name: 'steamInventoryPrivate',
      desc: '',
      args: [],
    );
  }

  /// `Seller cancels the offer`
  String get sellerCancelTrade {
    return Intl.message(
      'Seller cancels the offer',
      name: 'sellerCancelTrade',
      desc: '',
      args: [],
    );
  }

  /// `Buyer cancels the offer`
  String get buyerCancelTrade {
    return Intl.message(
      'Buyer cancels the offer',
      name: 'buyerCancelTrade',
      desc: '',
      args: [],
    );
  }

  /// `Seller delivery timeout`
  String get sellerShipTimeout {
    return Intl.message(
      'Seller delivery timeout',
      name: 'sellerShipTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Trade error`
  String get tradeError {
    return Intl.message(
      'Trade error',
      name: 'tradeError',
      desc: '',
      args: [],
    );
  }

  /// `Buyer send offer timeout`
  String get buyerSendOfferTimeout {
    return Intl.message(
      'Buyer send offer timeout',
      name: 'buyerSendOfferTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Buyer failed to send the offer`
  String get buyerSendOfferFailed {
    return Intl.message(
      'Buyer failed to send the offer',
      name: 'buyerSendOfferFailed',
      desc: '',
      args: [],
    );
  }

  /// `Buyers take time out in receiving it.`
  String get buyerReceiveTimeout {
    return Intl.message(
      'Buyers take time out in receiving it.',
      name: 'buyerReceiveTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Buyer account is abnormal`
  String get buyerAccountError {
    return Intl.message(
      'Buyer account is abnormal',
      name: 'buyerAccountError',
      desc: '',
      args: [],
    );
  }

  /// `Seller account is abnormal`
  String get sellerAccountError {
    return Intl.message(
      'Seller account is abnormal',
      name: 'sellerAccountError',
      desc: '',
      args: [],
    );
  }

  /// `Patch`
  String get clothChapter {
    return Intl.message(
      'Patch',
      name: 'clothChapter',
      desc: '',
      args: [],
    );
  }

  /// `Top up notice`
  String get rechargeNote {
    return Intl.message(
      'Top up notice',
      name: 'rechargeNote',
      desc: '',
      args: [],
    );
  }

  /// `1. The top up balance is non-cash balance, which can only be used for items purchase and purchase, not cash withdrawal.`
  String get rechargeNote1 {
    return Intl.message(
      '1. The top up balance is non-cash balance, which can only be used for items purchase and purchase, not cash withdrawal.',
      name: 'rechargeNote1',
      desc: '',
      args: [],
    );
  }

  /// `2.The recharge limit is {min}~{max}.`
  String rechargeNote2(Object min, Object max) {
    return Intl.message(
      '2.The recharge limit is $min~$max.',
      name: 'rechargeNote2',
      desc: '',
      args: [min, max],
    );
  }

  /// `3.A refund service charge of 1% of the recharge amount will be charged for the refund.`
  String get rechargeNote3 {
    return Intl.message(
      '3.A refund service charge of 1% of the recharge amount will be charged for the refund.',
      name: 'rechargeNote3',
      desc: '',
      args: [],
    );
  }

  /// `Money to withdraw`
  String get withdrawAmount {
    return Intl.message(
      'Money to withdraw',
      name: 'withdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the withdrawal amount`
  String get pleaseInputWithdrawAmount {
    return Intl.message(
      'Please enter the withdrawal amount',
      name: 'pleaseInputWithdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `Account to receive`
  String get withdrawIncomeAccount {
    return Intl.message(
      'Account to receive',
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

  /// `Processing`
  String get processing {
    return Intl.message(
      'Processing',
      name: 'processing',
      desc: '',
      args: [],
    );
  }

  /// `Ordinary`
  String get ordinary {
    return Intl.message(
      'Ordinary',
      name: 'ordinary',
      desc: '',
      args: [],
    );
  }

  /// `Anniversary`
  String get anniversary {
    return Intl.message(
      'Anniversary',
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

  /// `Fill now`
  String get fillInfo {
    return Intl.message(
      'Fill now',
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

  /// `Waiting for seller sending offer`
  String get waitingSellerOffer {
    return Intl.message(
      'Waiting for seller sending offer',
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

  /// `Go to set`
  String get goToSet {
    return Intl.message(
      'Go to set',
      name: 'goToSet',
      desc: '',
      args: [],
    );
  }

  /// `Network error`
  String get networkError {
    return Intl.message(
      'Network error',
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

  /// `Hour`
  String get hour {
    return Intl.message(
      'Hour',
      name: 'hour',
      desc: '',
      args: [],
    );
  }

  /// `Login now`
  String get loginAtOnce {
    return Intl.message(
      'Login now',
      name: 'loginAtOnce',
      desc: '',
      args: [],
    );
  }

  /// `Login to CS2GO to see more`
  String get loginLookMoreRemind {
    return Intl.message(
      'Login to CS2GO to see more',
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

  /// `What is`
  String get whatIs {
    return Intl.message(
      'What is',
      name: 'whatIs',
      desc: '',
      args: [],
    );
  }

  /// `Remaining time of payment`
  String get leftTimeToPay {
    return Intl.message(
      'Remaining time of payment',
      name: 'leftTimeToPay',
      desc: '',
      args: [],
    );
  }

  /// `The total payment`
  String get totalToPay {
    return Intl.message(
      'The total payment',
      name: 'totalToPay',
      desc: '',
      args: [],
    );
  }

  /// `(During the event, the handling fee will be waived)`
  String get noFeeInPromotionPeriod {
    return Intl.message(
      '(During the event, the handling fee will be waived)',
      name: 'noFeeInPromotionPeriod',
      desc: '',
      args: [],
    );
  }

  /// `Please go to My Wallet to check`
  String get pleaseGotoWalletCheck {
    return Intl.message(
      'Please go to My Wallet to check',
      name: 'pleaseGotoWalletCheck',
      desc: '',
      args: [],
    );
  }

  /// `Maximum withdraw`
  String get maxWithdraw {
    return Intl.message(
      'Maximum withdraw',
      name: 'maxWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Bank card`
  String get bankCard {
    return Intl.message(
      'Bank card',
      name: 'bankCard',
      desc: '',
      args: [],
    );
  }

  /// `Please wait for coming`
  String get pleaseWaitForComing {
    return Intl.message(
      'Please wait for coming',
      name: 'pleaseWaitForComing',
      desc: '',
      args: [],
    );
  }

  /// `Please add`
  String get pleaseAdd {
    return Intl.message(
      'Please add',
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

  /// `Contact the customer service`
  String get contactCustomerService {
    return Intl.message(
      'Contact the customer service',
      name: 'contactCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message(
      'Add',
      name: 'add',
      desc: '',
      args: [],
    );
  }

  /// `Please bind the card holder's bank card`
  String get pleaseBindOwnerBankCard {
    return Intl.message(
      'Please bind the card holder\'s bank card',
      name: 'pleaseBindOwnerBankCard',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get personName {
    return Intl.message(
      'Name',
      name: 'personName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your {object}`
  String pleaseInputYour(Object object) {
    return Intl.message(
      'Please enter your $object',
      name: 'pleaseInputYour',
      desc: '',
      args: [object],
    );
  }

  /// `Bank account number`
  String get bankCardNumber {
    return Intl.message(
      'Bank account number',
      name: 'bankCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter {length}  bank account number`
  String pleaseInputBankCardNumberWithLength(Object length) {
    return Intl.message(
      'Please enter $length  bank account number',
      name: 'pleaseInputBankCardNumberWithLength',
      desc: '',
      args: [length],
    );
  }

  /// `It has been submitted and is expected to arrive within {days}`
  String submittedAndWillTransferredAfterDays(Object days) {
    return Intl.message(
      'It has been submitted and is expected to arrive within $days',
      name: 'submittedAndWillTransferredAfterDays',
      desc: '',
      args: [days],
    );
  }

  /// `The seller will send the offer within 12 hours, you need to confirm it within 12 hours after the seller send the offer, please pay attention to the message notification.`
  String get dqfBuySuccessMessage {
    return Intl.message(
      'The seller will send the offer within 12 hours, you need to confirm it within 12 hours after the seller send the offer, please pay attention to the message notification.',
      name: 'dqfBuySuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `Welfare big broadcast!!`
  String get webSendWelfare {
    return Intl.message(
      'Welfare big broadcast!!',
      name: 'webSendWelfare',
      desc: '',
      args: [],
    );
  }

  /// `The winning record`
  String get webAwardRecord {
    return Intl.message(
      'The winning record',
      name: 'webAwardRecord',
      desc: '',
      args: [],
    );
  }

  /// `Lottery`
  String get webLottery {
    return Intl.message(
      'Lottery',
      name: 'webLottery',
      desc: '',
      args: [],
    );
  }

  /// `Invite friends to get a chance to  get your free lottery.`
  String get webInviteFriendGetLotteryTime {
    return Intl.message(
      'Invite friends to get a chance to  get your free lottery.',
      name: 'webInviteFriendGetLotteryTime',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for coming`
  String get webThankYouForYourPatronage {
    return Intl.message(
      'Thank you for coming',
      name: 'webThankYouForYourPatronage',
      desc: '',
      args: [],
    );
  }

  /// `Remaining times`
  String get webLotteryTimes {
    return Intl.message(
      'Remaining times',
      name: 'webLotteryTimes',
      desc: '',
      args: [],
    );
  }

  /// `****You have received {number} lucky draw opportunities`
  String webYourTotalLotteryTimes(Object number) {
    return Intl.message(
      '****You have received $number lucky draw opportunities',
      name: 'webYourTotalLotteryTimes',
      desc: '',
      args: [number],
    );
  }

  /// `Enter he invitation code, you and your friend will get an invitation each.`
  String get webInputInviteCodeGetOneTime {
    return Intl.message(
      'Enter he invitation code, you and your friend will get an invitation each.',
      name: 'webInputInviteCodeGetOneTime',
      desc: '',
      args: [],
    );
  }

  /// `Bind`
  String get webBind {
    return Intl.message(
      'Bind',
      name: 'webBind',
      desc: '',
      args: [],
    );
  }

  /// `The activity rules`
  String get webActivityRules {
    return Intl.message(
      'The activity rules',
      name: 'webActivityRules',
      desc: '',
      args: [],
    );
  }

  /// `Get it now`
  String get webGetItNow {
    return Intl.message(
      'Get it now',
      name: 'webGetItNow',
      desc: '',
      args: [],
    );
  }

  /// `Failure to get it`
  String get webReceiveFailed {
    return Intl.message(
      'Failure to get it',
      name: 'webReceiveFailed',
      desc: '',
      args: [],
    );
  }

  /// `Got it`
  String get webReceiveSuccess {
    return Intl.message(
      'Got it',
      name: 'webReceiveSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Top up`
  String get webRecharge {
    return Intl.message(
      'Top up',
      name: 'webRecharge',
      desc: '',
      args: [],
    );
  }

  /// `We are sending the trade offer, please check.`
  String get webSendOfferPayAttentionToCheck {
    return Intl.message(
      'We are sending the trade offer, please check.',
      name: 'webSendOfferPayAttentionToCheck',
      desc: '',
      args: [],
    );
  }

  /// `Good luck!`
  String get webGoodLuck {
    return Intl.message(
      'Good luck!',
      name: 'webGoodLuck',
      desc: '',
      args: [],
    );
  }

  /// `Go immediately`
  String get webGoNow {
    return Intl.message(
      'Go immediately',
      name: 'webGoNow',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam information is incomplete and cannot be collected, please go to complete it`
  String get webSteamMsgDefectUnableToCollect {
    return Intl.message(
      'Your Steam information is incomplete and cannot be collected, please go to complete it',
      name: 'webSteamMsgDefectUnableToCollect',
      desc: '',
      args: [],
    );
  }

  /// `Steam information is incomplete.`
  String get webSteamMsgDefect {
    return Intl.message(
      'Steam information is incomplete.',
      name: 'webSteamMsgDefect',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the invite code`
  String get webPleaseInputInviteCode {
    return Intl.message(
      'Please enter the invite code',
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

  /// `Bank agent`
  String get bankAgent {
    return Intl.message(
      'Bank agent',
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

  /// `Sell CSGO skin on CS2GO, the lowest fee in the world`
  String get webSellOnCS2GOMinimumHandlingCharge {
    return Intl.message(
      'Sell CSGO skin on CS2GO, the lowest fee in the world',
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

  /// `Come back tomorrow, once a day`
  String get webComeBackTomorrowGetOnceTime {
    return Intl.message(
      'Come back tomorrow, once a day',
      name: 'webComeBackTomorrowGetOnceTime',
      desc: '',
      args: [],
    );
  }

  /// `Invite friends`
  String get webInviteFriend {
    return Intl.message(
      'Invite friends',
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

  /// `Congratulations! get a weapon name`
  String get webCongratulationsOnGetting {
    return Intl.message(
      'Congratulations! get a weapon name',
      name: 'webCongratulationsOnGetting',
      desc: '',
      args: [],
    );
  }

  /// `***1. Each person can win one lucky draw every day.`
  String get webActivityLotteryRulesFirst {
    return Intl.message(
      '***1. Each person can win one lucky draw every day.',
      name: 'webActivityLotteryRulesFirst',
      desc: '',
      args: [],
    );
  }

  /// `***2. Bind others' invitation code will get a lucky draw.`
  String get webActivityLotteryRulesSecond {
    return Intl.message(
      '***2. Bind others\' invitation code will get a lucky draw.',
      name: 'webActivityLotteryRulesSecond',
      desc: '',
      args: [],
    );
  }

  /// `****3. Each user invited will get an extra chance to draw a prize（Increase the number of draws to no more than 20 times）`
  String get webActivityLotteryRulesThird {
    return Intl.message(
      '****3. Each user invited will get an extra chance to draw a prize（Increase the number of draws to no more than 20 times）',
      name: 'webActivityLotteryRulesThird',
      desc: '',
      args: [],
    );
  }

  /// `4. The winning prize is only valid for the duration of the event.`
  String get webActivityLotteryRulesFourth {
    return Intl.message(
      '4. The winning prize is only valid for the duration of the event.',
      name: 'webActivityLotteryRulesFourth',
      desc: '',
      args: [],
    );
  }

  /// `5. CS2GO reserves the right of final interpretation of this activity.`
  String get webActivityLotteryRulesFifth {
    return Intl.message(
      '5. CS2GO reserves the right of final interpretation of this activity.',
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

  /// `Pulling to refresh`
  String get webPullingText {
    return Intl.message(
      'Pulling to refresh',
      name: 'webPullingText',
      desc: '',
      args: [],
    );
  }

  /// `Release to refresh data`
  String get webLoosingText {
    return Intl.message(
      'Release to refresh data',
      name: 'webLoosingText',
      desc: '',
      args: [],
    );
  }

  /// `Loading`
  String get webLoadingText {
    return Intl.message(
      'Loading',
      name: 'webLoadingText',
      desc: '',
      args: [],
    );
  }

  /// `Refresh successfully`
  String get webSuccessText {
    return Intl.message(
      'Refresh successfully',
      name: 'webSuccessText',
      desc: '',
      args: [],
    );
  }

  /// `No more data`
  String get webFinishedText {
    return Intl.message(
      'No more data',
      name: 'webFinishedText',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for providing`
  String get webPrizeWaitProvide {
    return Intl.message(
      'Waiting for providing',
      name: 'webPrizeWaitProvide',
      desc: '',
      args: [],
    );
  }

  /// `Provisioning in progress`
  String get webPrizeProviding {
    return Intl.message(
      'Provisioning in progress',
      name: 'webPrizeProviding',
      desc: '',
      args: [],
    );
  }

  /// `Run out of times`
  String get webLotteryNoMoreTimes {
    return Intl.message(
      'Run out of times',
      name: 'webLotteryNoMoreTimes',
      desc: '',
      args: [],
    );
  }

  /// `Load failed`
  String get webLoadErrorText {
    return Intl.message(
      'Load failed',
      name: 'webLoadErrorText',
      desc: '',
      args: [],
    );
  }

  /// `Share to get it`
  String get webGetItByShare {
    return Intl.message(
      'Share to get it',
      name: 'webGetItByShare',
      desc: '',
      args: [],
    );
  }

  /// `The accumulated top-up > ฿ 10 can get it`
  String get webGetItByCumulativeRechargeTen {
    return Intl.message(
      'The accumulated top-up > ฿ 10 can get it',
      name: 'webGetItByCumulativeRechargeTen',
      desc: '',
      args: [],
    );
  }

  /// `Share the good news to your friends.`
  String get webShareGoodNewsToFriend {
    return Intl.message(
      'Share the good news to your friends.',
      name: 'webShareGoodNewsToFriend',
      desc: '',
      args: [],
    );
  }

  /// `Download CS2GO and get your free lottery`
  String get webDownloadLotteryPrizeAtNow {
    return Intl.message(
      'Download CS2GO and get your free lottery',
      name: 'webDownloadLotteryPrizeAtNow',
      desc: '',
      args: [],
    );
  }

  /// `Your friend's invite code：{code}`
  String webYourFriendInviteCode(Object code) {
    return Intl.message(
      'Your friend\'s invite code：$code',
      name: 'webYourFriendInviteCode',
      desc: '',
      args: [code],
    );
  }

  /// `Login and put the invite code,  you and your friend will get one more change of the lottery.`
  String get webLoginAndInputInviteCodeAddOnce {
    return Intl.message(
      'Login and put the invite code,  you and your friend will get one more change of the lottery.',
      name: 'webLoginAndInputInviteCodeAddOnce',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get webCopy {
    return Intl.message(
      'Copy',
      name: 'webCopy',
      desc: '',
      args: [],
    );
  }

  /// `Copied`
  String get webCopySuccess {
    return Intl.message(
      'Copied',
      name: 'webCopySuccess',
      desc: '',
      args: [],
    );
  }

  /// `Copy failed`
  String get webCopyFail {
    return Intl.message(
      'Copy failed',
      name: 'webCopyFail',
      desc: '',
      args: [],
    );
  }

  /// `Modify`
  String get modify {
    return Intl.message(
      'Modify',
      name: 'modify',
      desc: '',
      args: [],
    );
  }

  /// `Please log in`
  String get webPleaseLogin {
    return Intl.message(
      'Please log in',
      name: 'webPleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `Go to inventory.`
  String get goToInventory {
    return Intl.message(
      'Go to inventory.',
      name: 'goToInventory',
      desc: '',
      args: [],
    );
  }

  /// `You have topped up.`
  String get webYouHavRecharge {
    return Intl.message(
      'You have topped up.',
      name: 'webYouHavRecharge',
      desc: '',
      args: [],
    );
  }

  /// `Select one of the three.`
  String get webSelectOneFromThree {
    return Intl.message(
      'Select one of the three.',
      name: 'webSelectOneFromThree',
      desc: '',
      args: [],
    );
  }

  /// `Receive`
  String get webReceive {
    return Intl.message(
      'Receive',
      name: 'webReceive',
      desc: '',
      args: [],
    );
  }

  /// `Already received`
  String get webHadReceive {
    return Intl.message(
      'Already received',
      name: 'webHadReceive',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get webSelect {
    return Intl.message(
      'Select',
      name: 'webSelect',
      desc: '',
      args: [],
    );
  }

  /// `Selected`
  String get webHadSelect {
    return Intl.message(
      'Selected',
      name: 'webHadSelect',
      desc: '',
      args: [],
    );
  }

  /// `CSGO skin free lottery`
  String get webActivityFreeLottery {
    return Intl.message(
      'CSGO skin free lottery',
      name: 'webActivityFreeLottery',
      desc: '',
      args: [],
    );
  }

  /// `Cumulative top-up award`
  String get webActivityCumulativeRecharge {
    return Intl.message(
      'Cumulative top-up award',
      name: 'webActivityCumulativeRecharge',
      desc: '',
      args: [],
    );
  }

  /// `The operation failure, try it again?`
  String get failedPleaseTryOrNot {
    return Intl.message(
      'The operation failure, try it again?',
      name: 'failedPleaseTryOrNot',
      desc: '',
      args: [],
    );
  }

  /// `No operation is required for this order. Please confirm the status`
  String get pleaseCheckOrderStatus {
    return Intl.message(
      'No operation is required for this order. Please confirm the status',
      name: 'pleaseCheckOrderStatus',
      desc: '',
      args: [],
    );
  }

  /// `Please go to the Steam Token  to confirm.`
  String get pleaseConfirmToken {
    return Intl.message(
      'Please go to the Steam Token  to confirm.',
      name: 'pleaseConfirmToken',
      desc: '',
      args: [],
    );
  }

  /// `Items sold`
  String get marketItemNotExist {
    return Intl.message(
      'Items sold',
      name: 'marketItemNotExist',
      desc: '',
      args: [],
    );
  }

  /// `Parsing`
  String get parsingToPrepare {
    return Intl.message(
      'Parsing',
      name: 'parsingToPrepare',
      desc: '',
      args: [],
    );
  }

  /// `Being parsed`
  String get parsingOngoing {
    return Intl.message(
      'Being parsed',
      name: 'parsingOngoing',
      desc: '',
      args: [],
    );
  }

  /// `View request has been initiated, please wait patiently`
  String get waitAMoment {
    return Intl.message(
      'View request has been initiated, please wait patiently',
      name: 'waitAMoment',
      desc: '',
      args: [],
    );
  }

  /// `Copy URL to paste board`
  String get shareActiveLink {
    return Intl.message(
      'Copy URL to paste board',
      name: 'shareActiveLink',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Check the Steam Market`
  String get goSteam {
    return Intl.message(
      'Check the Steam Market',
      name: 'goSteam',
      desc: '',
      args: [],
    );
  }

  /// `Help`
  String get help {
    return Intl.message(
      'Help',
      name: 'help',
      desc: '',
      args: [],
    );
  }

  /// `Steam market`
  String get steamMarket {
    return Intl.message(
      'Steam market',
      name: 'steamMarket',
      desc: '',
      args: [],
    );
  }

  /// `Expected arrival of account`
  String get estimatedWithdraw {
    return Intl.message(
      'Expected arrival of account',
      name: 'estimatedWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Saved`
  String get saveSuccess {
    return Intl.message(
      'Saved',
      name: 'saveSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Not saved`
  String get saveFailed {
    return Intl.message(
      'Not saved',
      name: 'saveFailed',
      desc: '',
      args: [],
    );
  }

  /// `Image loading failed...`
  String get imageLoadingFailed {
    return Intl.message(
      'Image loading failed...',
      name: 'imageLoadingFailed',
      desc: '',
      args: [],
    );
  }

  /// `Page loading error, try again?`
  String get pageErrorRetryOrNot {
    return Intl.message(
      'Page loading error, try again?',
      name: 'pageErrorRetryOrNot',
      desc: '',
      args: [],
    );
  }

  /// `The withdrawal balance is out of the range`
  String get cashBalanceOutRange {
    return Intl.message(
      'The withdrawal balance is out of the range',
      name: 'cashBalanceOutRange',
      desc: '',
      args: [],
    );
  }

  /// `The number of withdrawals that day has reached the maximum.`
  String get tooManyWithdraw {
    return Intl.message(
      'The number of withdrawals that day has reached the maximum.',
      name: 'tooManyWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Contract damage`
  String get contractDamage {
    return Intl.message(
      'Contract damage',
      name: 'contractDamage',
      desc: '',
      args: [],
    );
  }

  /// `Refund`
  String get refund {
    return Intl.message(
      'Refund',
      name: 'refund',
      desc: '',
      args: [],
    );
  }

  /// `Award`
  String get award {
    return Intl.message(
      'Award',
      name: 'award',
      desc: '',
      args: [],
    );
  }

  /// `Please buy again.`
  String get pleaseReTryBuy {
    return Intl.message(
      'Please buy again.',
      name: 'pleaseReTryBuy',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for your payment`
  String get waitingToPay {
    return Intl.message(
      'Waiting for your payment',
      name: 'waitingToPay',
      desc: '',
      args: [],
    );
  }

  /// `Wait to get the payment code`
  String get waitingForPayCode {
    return Intl.message(
      'Wait to get the payment code',
      name: 'waitingForPayCode',
      desc: '',
      args: [],
    );
  }

  /// `Failed to send the trade offer, try it again?`
  String get sendTradeOfferFailedRetryOrNot {
    return Intl.message(
      'Failed to send the trade offer, try it again?',
      name: 'sendTradeOfferFailedRetryOrNot',
      desc: '',
      args: [],
    );
  }

  /// `Download it now`
  String get webDownloadNow {
    return Intl.message(
      'Download it now',
      name: 'webDownloadNow',
      desc: '',
      args: [],
    );
  }

  /// `download cs2go`
  String get webDownloadApp {
    return Intl.message(
      'download cs2go',
      name: 'webDownloadApp',
      desc: '',
      args: [],
    );
  }

  /// `Exterior value`
  String get abrasion {
    return Intl.message(
      'Exterior value',
      name: 'abrasion',
      desc: '',
      args: [],
    );
  }

  /// `Skin plant`
  String get paintSeed {
    return Intl.message(
      'Skin plant',
      name: 'paintSeed',
      desc: '',
      args: [],
    );
  }

  /// `Skin number`
  String get skinNumber {
    return Intl.message(
      'Skin number',
      name: 'skinNumber',
      desc: '',
      args: [],
    );
  }

  /// `After you payment, the seller will deliver  the items within 12 hours, and you need to receive it within 12 hours.`
  String get buyDqfPaymentNotice {
    return Intl.message(
      'After you payment, the seller will deliver  the items within 12 hours, and you need to receive it within 12 hours.',
      name: 'buyDqfPaymentNotice',
      desc: '',
      args: [],
    );
  }

  /// `Get the trade link successfully`
  String get getTradeOfferLinkSuccess {
    return Intl.message(
      'Get the trade link successfully',
      name: 'getTradeOfferLinkSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get the trade link`
  String get getTradeOfferLinkFail {
    return Intl.message(
      'Failed to get the trade link',
      name: 'getTradeOfferLinkFail',
      desc: '',
      args: [],
    );
  }

  /// `Get the API KEY successfully`
  String get getApiKeySuccess {
    return Intl.message(
      'Get the API KEY successfully',
      name: 'getApiKeySuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get the API KEY`
  String get getApiKeyFail {
    return Intl.message(
      'Failed to get the API KEY',
      name: 'getApiKeyFail',
      desc: '',
      args: [],
    );
  }

  /// `Marked`
  String get webCollectionSuccess {
    return Intl.message(
      'Marked',
      name: 'webCollectionSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Cancel collection successfully`
  String get webCancelCollection {
    return Intl.message(
      'Cancel collection successfully',
      name: 'webCancelCollection',
      desc: '',
      args: [],
    );
  }

  /// `Followed`
  String get webFocusSuccess {
    return Intl.message(
      'Followed',
      name: 'webFocusSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Unfollowed`
  String get webCancelFocus {
    return Intl.message(
      'Unfollowed',
      name: 'webCancelFocus',
      desc: '',
      args: [],
    );
  }

  /// `Please complete the following information before sell`
  String get pleaseFillNextInfoBeforeSell {
    return Intl.message(
      'Please complete the following information before sell',
      name: 'pleaseFillNextInfoBeforeSell',
      desc: '',
      args: [],
    );
  }

  /// `Steam information is unpublished.`
  String get steamInfoNoPublic {
    return Intl.message(
      'Steam information is unpublished.',
      name: 'steamInfoNoPublic',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam information is not public, please update the settings to avoid failed transactions.`
  String get steamInfoNoPublicDescribe {
    return Intl.message(
      'Your Steam information is not public, please update the settings to avoid failed transactions.',
      name: 'steamInfoNoPublicDescribe',
      desc: '',
      args: [],
    );
  }

  /// `Your API key is invalid. Please update the API key in time to avoid transaction failure.`
  String get steamApiKeyErrorDescribe {
    return Intl.message(
      'Your API key is invalid. Please update the API key in time to avoid transaction failure.',
      name: 'steamApiKeyErrorDescribe',
      desc: '',
      args: [],
    );
  }

  /// `Your trading link is invalid, please update the trading link in time to avoid trading failure.`
  String get steamTradeUrlErrorDescribe {
    return Intl.message(
      'Your trading link is invalid, please update the trading link in time to avoid trading failure.',
      name: 'steamTradeUrlErrorDescribe',
      desc: '',
      args: [],
    );
  }

  /// `trade offer wait to send`
  String get tradeOfferWaitSend {
    return Intl.message(
      'trade offer wait to send',
      name: 'tradeOfferWaitSend',
      desc: '',
      args: [],
    );
  }

  /// `There is a trade offer wait to send, do you want to send it?`
  String get tradeOfferWaitSendDescribe {
    return Intl.message(
      'There is a trade offer wait to send, do you want to send it?',
      name: 'tradeOfferWaitSendDescribe',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam account cannot be traded.`
  String get steamAccountNotTrade {
    return Intl.message(
      'Your Steam account cannot be traded.',
      name: 'steamAccountNotTrade',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam account cannot be traded, click here for details.`
  String get steamAccountNotTradeDesc {
    return Intl.message(
      'Your Steam account cannot be traded, click here for details.',
      name: 'steamAccountNotTradeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Go to look`
  String get goToLook {
    return Intl.message(
      'Go to look',
      name: 'goToLook',
      desc: '',
      args: [],
    );
  }

  /// `The items you buy,  need to handle the offer.`
  String get needBuyOrderHandle {
    return Intl.message(
      'The items you buy,  need to handle the offer.',
      name: 'needBuyOrderHandle',
      desc: '',
      args: [],
    );
  }

  /// `The items you sell, need to handle the offer.`
  String get needSellOrderHandle {
    return Intl.message(
      'The items you sell, need to handle the offer.',
      name: 'needSellOrderHandle',
      desc: '',
      args: [],
    );
  }

  /// `Orders wait to pay`
  String get buyOrderWaitPay {
    return Intl.message(
      'Orders wait to pay',
      name: 'buyOrderWaitPay',
      desc: '',
      args: [],
    );
  }

  /// `You current have orders wait to pay, please go to pay.`
  String get buyOrderWaitPayDesc {
    return Intl.message(
      'You current have orders wait to pay, please go to pay.',
      name: 'buyOrderWaitPayDesc',
      desc: '',
      args: [],
    );
  }

  /// `You have a transaction need Guard confirmation`
  String get needGuardConfirmDesc {
    return Intl.message(
      'You have a transaction need Guard confirmation',
      name: 'needGuardConfirmDesc',
      desc: '',
      args: [],
    );
  }

  /// `The bank account is incorrect`
  String get bankcardNumberError {
    return Intl.message(
      'The bank account is incorrect',
      name: 'bankcardNumberError',
      desc: '',
      args: [],
    );
  }

  /// `recent 7 days`
  String get recentlySevenDays {
    return Intl.message(
      'recent 7 days',
      name: 'recentlySevenDays',
      desc: '',
      args: [],
    );
  }

  /// `recent 30 days`
  String get recentlyThirtyDays {
    return Intl.message(
      'recent 30 days',
      name: 'recentlyThirtyDays',
      desc: '',
      args: [],
    );
  }

  /// `recent 60 days`
  String get recentlySixtyDays {
    return Intl.message(
      'recent 60 days',
      name: 'recentlySixtyDays',
      desc: '',
      args: [],
    );
  }

  /// `Loading, please wait.`
  String get loadingWaitMoment {
    return Intl.message(
      'Loading, please wait.',
      name: 'loadingWaitMoment',
      desc: '',
      args: [],
    );
  }

  /// `Load error, click to try again`
  String get loadErrorClickRetry {
    return Intl.message(
      'Load error, click to try again',
      name: 'loadErrorClickRetry',
      desc: '',
      args: [],
    );
  }

  /// `No data`
  String get noData {
    return Intl.message(
      'No data',
      name: 'noData',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get complete {
    return Intl.message(
      'Complete',
      name: 'complete',
      desc: '',
      args: [],
    );
  }

  /// `Data does not exist`
  String get dataNotFound {
    return Intl.message(
      'Data does not exist',
      name: 'dataNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Hour`
  String get timeUnitHour {
    return Intl.message(
      'Hour',
      name: 'timeUnitHour',
      desc: '',
      args: [],
    );
  }

  /// `Minute`
  String get timeUnitMinute {
    return Intl.message(
      'Minute',
      name: 'timeUnitMinute',
      desc: '',
      args: [],
    );
  }

  /// `Second`
  String get timeUnitSecond {
    return Intl.message(
      'Second',
      name: 'timeUnitSecond',
      desc: '',
      args: [],
    );
  }

  /// `{num} years ago`
  String agoYears(Object num) {
    return Intl.message(
      '$num years ago',
      name: 'agoYears',
      desc: '',
      args: [num],
    );
  }

  /// `{num} days ago`
  String agoDays(Object num) {
    return Intl.message(
      '$num days ago',
      name: 'agoDays',
      desc: '',
      args: [num],
    );
  }

  /// `{num} hours ago`
  String agoHours(Object num) {
    return Intl.message(
      '$num hours ago',
      name: 'agoHours',
      desc: '',
      args: [num],
    );
  }

  /// `{num} minutes ago`
  String agoMinutes(Object num) {
    return Intl.message(
      '$num minutes ago',
      name: 'agoMinutes',
      desc: '',
      args: [num],
    );
  }

  /// `The recent order`
  String get recentOrders {
    return Intl.message(
      'The recent order',
      name: 'recentOrders',
      desc: '',
      args: [],
    );
  }

  /// `A total of {num} items were transacted`
  String recentOrderNumbers(Object num) {
    return Intl.message(
      'A total of $num items were transacted',
      name: 'recentOrderNumbers',
      desc: '',
      args: [num],
    );
  }

  /// `Version update`
  String get versionUpdate {
    return Intl.message(
      'Version update',
      name: 'versionUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Ignore`
  String get ignore {
    return Intl.message(
      'Ignore',
      name: 'ignore',
      desc: '',
      args: [],
    );
  }

  /// `Up date now`
  String get updateNow {
    return Intl.message(
      'Up date now',
      name: 'updateNow',
      desc: '',
      args: [],
    );
  }

  /// `Give up`
  String get giveUp {
    return Intl.message(
      'Give up',
      name: 'giveUp',
      desc: '',
      args: [],
    );
  }

  /// `Tips`
  String get tips {
    return Intl.message(
      'Tips',
      name: 'tips',
      desc: '',
      args: [],
    );
  }

  /// `If you return, you will be deemed to have given up this "0 yuan purchase" activity.`
  String get tipsZeroBuyActivityGiveUp {
    return Intl.message(
      'If you return, you will be deemed to have given up this "0 yuan purchase" activity.',
      name: 'tipsZeroBuyActivityGiveUp',
      desc: '',
      args: [],
    );
  }

  /// `Click to buy`
  String get clickToBuy {
    return Intl.message(
      'Click to buy',
      name: 'clickToBuy',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO Steam items trading platform`
  String get webCS2GOPlatform {
    return Intl.message(
      'CS2GO Steam items trading platform',
      name: 'webCS2GOPlatform',
      desc: '',
      args: [],
    );
  }

  /// `Faster, cheaper and safer`
  String get webFasterCheaperSafer {
    return Intl.message(
      'Faster, cheaper and safer',
      name: 'webFasterCheaperSafer',
      desc: '',
      args: [],
    );
  }

  /// `Open`
  String get open {
    return Intl.message(
      'Open',
      name: 'open',
      desc: '',
      args: [],
    );
  }

  /// `{num}purchase order`
  String currentWantingNum(Object num) {
    return Intl.message(
      '${num}purchase order',
      name: 'currentWantingNum',
      desc: '',
      args: [num],
    );
  }

  /// `Balance can be withdrawn.`
  String get balanceWithdrawal {
    return Intl.message(
      'Balance can be withdrawn.',
      name: 'balanceWithdrawal',
      desc: '',
      args: [],
    );
  }

  /// `The balance is obtained by selling items, which can be withdrawn.`
  String get balanceWithdrawalDesc {
    return Intl.message(
      'The balance is obtained by selling items, which can be withdrawn.',
      name: 'balanceWithdrawalDesc',
      desc: '',
      args: [],
    );
  }

  /// `Balance non-withdrawals.`
  String get balanceNoWithdrawal {
    return Intl.message(
      'Balance non-withdrawals.',
      name: 'balanceNoWithdrawal',
      desc: '',
      args: [],
    );
  }

  /// `The balance is obtained by recharging and can only be used for item purchase, not withdrawal (this balance is preferred for balance expenditure)`
  String get balanceNoWithdrawalDesc {
    return Intl.message(
      'The balance is obtained by recharging and can only be used for item purchase, not withdrawal (this balance is preferred for balance expenditure)',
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

  /// `Contains the balance of the purchase request and purchase order in progress, Including withdrawable and non withdrawable balances`
  String get balanceFrozenDesc {
    return Intl.message(
      'Contains the balance of the purchase request and purchase order in progress, Including withdrawable and non withdrawable balances',
      name: 'balanceFrozenDesc',
      desc: '',
      args: [],
    );
  }

  /// `Unable to get Steam registration time.`
  String get steamRegisterTimeUnavailable {
    return Intl.message(
      'Unable to get Steam registration time.',
      name: 'steamRegisterTimeUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `The Steam account does not match, please verify again.`
  String get steamAccountNotMatch {
    return Intl.message(
      'The Steam account does not match, please verify again.',
      name: 'steamAccountNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO new features`
  String get webBannerShareIntroduceTitle {
    return Intl.message(
      'CS2GO new features',
      name: 'webBannerShareIntroduceTitle',
      desc: '',
      args: [],
    );
  }

  /// `In order to inform you of the delivery in time, please bind the phone number.`
  String get bindPhoneDescribe {
    return Intl.message(
      'In order to inform you of the delivery in time, please bind the phone number.',
      name: 'bindPhoneDescribe',
      desc: '',
      args: [],
    );
  }

  /// `Please verify the phone number which you want to change.`
  String get replaceBindPhoneDescribe {
    return Intl.message(
      'Please verify the phone number which you want to change.',
      name: 'replaceBindPhoneDescribe',
      desc: '',
      args: [],
    );
  }

  /// `Your phone number will only be used to receive transaction information. CS2GO will not use your phone number to request your Steam account or other information.`
  String get bindPhoneDescribeDetailed {
    return Intl.message(
      'Your phone number will only be used to receive transaction information. CS2GO will not use your phone number to request your Steam account or other information.',
      name: 'bindPhoneDescribeDetailed',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get pleaseInputPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseInputPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the SMS verification code`
  String get bindPhoneInputCodeDescribe {
    return Intl.message(
      'Please enter the SMS verification code',
      name: 'bindPhoneInputCodeDescribe',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the verification code`
  String get pleaseInputVerificationCode {
    return Intl.message(
      'Please enter the verification code',
      name: 'pleaseInputVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `The verification code is incorrect. Please try again.`
  String get errorTipsVerificationCodePleaseInputAgain {
    return Intl.message(
      'The verification code is incorrect. Please try again.',
      name: 'errorTipsVerificationCodePleaseInputAgain',
      desc: '',
      args: [],
    );
  }

  /// `Invite code`
  String get inviteCode {
    return Intl.message(
      'Invite code',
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

  /// `1. After you sending the trade offer, the seller will respond it within 12 hours.`
  String get buyTips1 {
    return Intl.message(
      '1. After you sending the trade offer, the seller will respond it within 12 hours.',
      name: 'buyTips1',
      desc: '',
      args: [],
    );
  }

  /// `2. Seller malicious cancellation,modification, timeout will be punished by the system,  and the payment will be refunded the way it came.`
  String get buyTips2 {
    return Intl.message(
      '2. Seller malicious cancellation,modification, timeout will be punished by the system,  and the payment will be refunded the way it came.',
      name: 'buyTips2',
      desc: '',
      args: [],
    );
  }

  /// `3. If you want to cancel the offer, please cancel it within 30 minutes after payment, otherwise you will be punished by the system.`
  String get buyTips3 {
    return Intl.message(
      '3. If you want to cancel the offer, please cancel it within 30 minutes after payment, otherwise you will be punished by the system.',
      name: 'buyTips3',
      desc: '',
      args: [],
    );
  }

  /// `*After the seller responds to the offer, you do not need to confirm it. Please do not accept the seller's modified Steam offer.`
  String get buyTips4 {
    return Intl.message(
      '*After the seller responds to the offer, you do not need to confirm it. Please do not accept the seller\'s modified Steam offer.',
      name: 'buyTips4',
      desc: '',
      args: [],
    );
  }

  /// `1. After buying, the seller will send the offer within 12 hours.`
  String get buyTips5 {
    return Intl.message(
      '1. After buying, the seller will send the offer within 12 hours.',
      name: 'buyTips5',
      desc: '',
      args: [],
    );
  }

  /// `2. Buyer will be punished by the system for malicious cancellations, timeouts and modify offers.`
  String get buyTips6 {
    return Intl.message(
      '2. Buyer will be punished by the system for malicious cancellations, timeouts and modify offers.',
      name: 'buyTips6',
      desc: '',
      args: [],
    );
  }

  /// `*After the seller send offer,  you have to confirm the it within 12 hours.  Please pay attention to the message notification.`
  String get buyTips7 {
    return Intl.message(
      '*After the seller send offer,  you have to confirm the it within 12 hours.  Please pay attention to the message notification.',
      name: 'buyTips7',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get custom {
    return Intl.message(
      'Custom',
      name: 'custom',
      desc: '',
      args: [],
    );
  }

  /// `Order does not exist`
  String get orderNotExist {
    return Intl.message(
      'Order does not exist',
      name: 'orderNotExist',
      desc: '',
      args: [],
    );
  }

  /// `Property description`
  String get propertyDescription {
    return Intl.message(
      'Property description',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Confirm phone number`
  String get confirmPhoneNumber {
    return Intl.message(
      'Confirm phone number',
      name: 'confirmPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Confirm verification code`
  String get confirmVerificationCode {
    return Intl.message(
      'Confirm verification code',
      name: 'confirmVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Payment failed, please try again`
  String get payFailedPleaseRetry {
    return Intl.message(
      'Payment failed, please try again',
      name: 'payFailedPleaseRetry',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resendCode {
    return Intl.message(
      'Resend',
      name: 'resendCode',
      desc: '',
      args: [],
    );
  }

  /// `Please send trade offer in APP`
  String get pleaseSendTradeOfferInApp {
    return Intl.message(
      'Please send trade offer in APP',
      name: 'pleaseSendTradeOfferInApp',
      desc: '',
      args: [],
    );
  }

  /// `Please go to the app to respond to the offer`
  String get pleaseResponseTradeOfferInApp {
    return Intl.message(
      'Please go to the app to respond to the offer',
      name: 'pleaseResponseTradeOfferInApp',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `APP download`
  String get appDownload {
    return Intl.message(
      'APP download',
      name: 'appDownload',
      desc: '',
      args: [],
    );
  }

  /// `You need to receive items within a limited time. Please download the APP to check the order status immediately`
  String get pleaseDownloadAppToRevealOrders {
    return Intl.message(
      'You need to receive items within a limited time. Please download the APP to check the order status immediately',
      name: 'pleaseDownloadAppToRevealOrders',
      desc: '',
      args: [],
    );
  }

  /// `Downloaded`
  String get havingDownload {
    return Intl.message(
      'Downloaded',
      name: 'havingDownload',
      desc: '',
      args: [],
    );
  }

  /// `Download now`
  String get downloadNow {
    return Intl.message(
      'Download now',
      name: 'downloadNow',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the transaction URL`
  String get pleaseInputURTradeUrl {
    return Intl.message(
      'Please enter the transaction URL',
      name: 'pleaseInputURTradeUrl',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the API key`
  String get pleaseInputApiKey {
    return Intl.message(
      'Please enter the API key',
      name: 'pleaseInputApiKey',
      desc: '',
      args: [],
    );
  }

  /// `Steam unable to trade`
  String get steamUnableToTrade {
    return Intl.message(
      'Steam unable to trade',
      name: 'steamUnableToTrade',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam unable to trade, please try again later`
  String get yourSteamUnableToTradePleaseTryAgainLater {
    return Intl.message(
      'Your Steam unable to trade, please try again later',
      name: 'yourSteamUnableToTradePleaseTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `You need to verify your bound Steam account. Please log in to the App to complete the verification`
  String get goAppVerifySteamCookie {
    return Intl.message(
      'You need to verify your bound Steam account. Please log in to the App to complete the verification',
      name: 'goAppVerifySteamCookie',
      desc: '',
      args: [],
    );
  }

  /// `Go to APP`
  String get goApp {
    return Intl.message(
      'Go to APP',
      name: 'goApp',
      desc: '',
      args: [],
    );
  }

  /// `Notice`
  String get notification {
    return Intl.message(
      'Notice',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `Your Steam account has no guard`
  String get yourSteamHasNoGuard {
    return Intl.message(
      'Your Steam account has no guard',
      name: 'yourSteamHasNoGuard',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO is a more convenient, cheaper and safer item trading platform. Buy items from CS2GO`
  String get webDesc {
    return Intl.message(
      'CS2GO is a more convenient, cheaper and safer item trading platform. Buy items from CS2GO',
      name: 'webDesc',
      desc: '',
      args: [],
    );
  }

  /// `Release to load more`
  String get canLoadingText {
    return Intl.message(
      'Release to load more',
      name: 'canLoadingText',
      desc: '',
      args: [],
    );
  }

  /// `Release to refresh`
  String get canRefreshText {
    return Intl.message(
      'Release to refresh',
      name: 'canRefreshText',
      desc: '',
      args: [],
    );
  }

  /// `Release to enter secondfloor`
  String get canTwoLevelText {
    return Intl.message(
      'Release to enter secondfloor',
      name: 'canTwoLevelText',
      desc: '',
      args: [],
    );
  }

  /// `Pull up load more`
  String get idleLoadingText {
    return Intl.message(
      'Pull up load more',
      name: 'idleLoadingText',
      desc: '',
      args: [],
    );
  }

  /// `Pull down refresh`
  String get idleRefreshText {
    return Intl.message(
      'Pull down refresh',
      name: 'idleRefreshText',
      desc: '',
      args: [],
    );
  }

  /// `Load failed`
  String get loadFailedText {
    return Intl.message(
      'Load failed',
      name: 'loadFailedText',
      desc: '',
      args: [],
    );
  }

  /// `Loading…`
  String get loadingText {
    return Intl.message(
      'Loading…',
      name: 'loadingText',
      desc: '',
      args: [],
    );
  }

  /// `No more data`
  String get noMoreText {
    return Intl.message(
      'No more data',
      name: 'noMoreText',
      desc: '',
      args: [],
    );
  }

  /// `Refresh completed`
  String get refreshCompleteText {
    return Intl.message(
      'Refresh completed',
      name: 'refreshCompleteText',
      desc: '',
      args: [],
    );
  }

  /// `Refresh failed`
  String get refreshFailedText {
    return Intl.message(
      'Refresh failed',
      name: 'refreshFailedText',
      desc: '',
      args: [],
    );
  }

  /// `Refreshing…`
  String get refreshingText {
    return Intl.message(
      'Refreshing…',
      name: 'refreshingText',
      desc: '',
      args: [],
    );
  }

  /// `Item info`
  String get goodsMsg {
    return Intl.message(
      'Item info',
      name: 'goodsMsg',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message(
      'Price',
      name: 'price',
      desc: '',
      args: [],
    );
  }

  /// `Type`
  String get type {
    return Intl.message(
      'Type',
      name: 'type',
      desc: '',
      args: [],
    );
  }

  /// `Time`
  String get time {
    return Intl.message(
      'Time',
      name: 'time',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get sizer {
    return Intl.message(
      'Filter',
      name: 'sizer',
      desc: '',
      args: [],
    );
  }

  /// `The current product has been bought by others. Next time, remember to act quickly~`
  String get goodsHadSellDetailTips {
    return Intl.message(
      'The current product has been bought by others. Next time, remember to act quickly~',
      name: 'goodsHadSellDetailTips',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get message {
    return Intl.message(
      'Message',
      name: 'message',
      desc: '',
      args: [],
    );
  }

  /// `Collection`
  String get mineMenuItemTitleMyCollect {
    return Intl.message(
      'Collection',
      name: 'mineMenuItemTitleMyCollect',
      desc: '',
      args: [],
    );
  }

  /// `3D view`
  String get viewing {
    return Intl.message(
      '3D view',
      name: 'viewing',
      desc: '',
      args: [],
    );
  }

  /// `Trend rank`
  String get trendRank {
    return Intl.message(
      'Trend rank',
      name: 'trendRank',
      desc: '',
      args: [],
    );
  }

  /// `Discount rank`
  String get discountRank {
    return Intl.message(
      'Discount rank',
      name: 'discountRank',
      desc: '',
      args: [],
    );
  }

  /// `Recommend section`
  String get recommendSection {
    return Intl.message(
      'Recommend section',
      name: 'recommendSection',
      desc: '',
      args: [],
    );
  }

  /// `Hot sales`
  String get hotSales {
    return Intl.message(
      'Hot sales',
      name: 'hotSales',
      desc: '',
      args: [],
    );
  }

  /// `Increase range`
  String get increaseRange {
    return Intl.message(
      'Increase range',
      name: 'increaseRange',
      desc: '',
      args: [],
    );
  }

  /// `Decrease range`
  String get decreaseRange {
    return Intl.message(
      'Decrease range',
      name: 'decreaseRange',
      desc: '',
      args: [],
    );
  }

  /// `Comparison`
  String get comparison {
    return Intl.message(
      'Comparison',
      name: 'comparison',
      desc: '',
      args: [],
    );
  }

  /// `The most professional CSGO item set`
  String get recommendSectionTitle {
    return Intl.message(
      'The most professional CSGO item set',
      name: 'recommendSectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Online service`
  String get onlineCustomerService {
    return Intl.message(
      'Online service',
      name: 'onlineCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `Glad to serve you`
  String get gladToServe {
    return Intl.message(
      'Glad to serve you',
      name: 'gladToServe',
      desc: '',
      args: [],
    );
  }

  /// `Official customer service`
  String get officialCustomerService {
    return Intl.message(
      'Official customer service',
      name: 'officialCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `Send mail`
  String get sendEmail {
    return Intl.message(
      'Send mail',
      name: 'sendEmail',
      desc: '',
      args: [],
    );
  }

  /// `Click to go to line to contact customer service`
  String get goToLineFeedBack {
    return Intl.message(
      'Click to go to line to contact customer service',
      name: 'goToLineFeedBack',
      desc: '',
      args: [],
    );
  }

  /// `Customer Service`
  String get customerServiceCenter {
    return Intl.message(
      'Customer Service',
      name: 'customerServiceCenter',
      desc: '',
      args: [],
    );
  }

  /// `Steam trade status`
  String get webSteamDescrip {
    return Intl.message(
      'Steam trade status',
      name: 'webSteamDescrip',
      desc: '',
      args: [],
    );
  }

  /// `Other settings`
  String get webRestsSet {
    return Intl.message(
      'Other settings',
      name: 'webRestsSet',
      desc: '',
      args: [],
    );
  }

  /// `Reacquire`
  String get webRegain {
    return Intl.message(
      'Reacquire',
      name: 'webRegain',
      desc: '',
      args: [],
    );
  }

  /// `Open`
  String get webStoreOpen {
    return Intl.message(
      'Open',
      name: 'webStoreOpen',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get webStoreClose {
    return Intl.message(
      'Close',
      name: 'webStoreClose',
      desc: '',
      args: [],
    );
  }

  /// `Unbound`
  String get webPhoneNotBind {
    return Intl.message(
      'Unbound',
      name: 'webPhoneNotBind',
      desc: '',
      args: [],
    );
  }

  /// `Change phone number`
  String get webChangePhoneNumber {
    return Intl.message(
      'Change phone number',
      name: 'webChangePhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Steam registration time`
  String get webRegistrationTimeSteam {
    return Intl.message(
      'Steam registration time',
      name: 'webRegistrationTimeSteam',
      desc: '',
      args: [],
    );
  }

  /// `2D view`
  String get web2dView {
    return Intl.message(
      '2D view',
      name: 'web2dView',
      desc: '',
      args: [],
    );
  }

  /// `Purchase amount`
  String get webRechargeAmount {
    return Intl.message(
      'Purchase amount',
      name: 'webRechargeAmount',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the purchase amount`
  String get webInputRechargeAmount {
    return Intl.message(
      'Please enter the purchase amount',
      name: 'webInputRechargeAmount',
      desc: '',
      args: [],
    );
  }

  /// `Bank Slip number`
  String get webBankSlip {
    return Intl.message(
      'Bank Slip number',
      name: 'webBankSlip',
      desc: '',
      args: [],
    );
  }

  /// `Recharge amount`
  String get webRechargePrice {
    return Intl.message(
      'Recharge amount',
      name: 'webRechargePrice',
      desc: '',
      args: [],
    );
  }

  /// `Payment methods`
  String get webPayMethods {
    return Intl.message(
      'Payment methods',
      name: 'webPayMethods',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get webRechargeState {
    return Intl.message(
      'Status',
      name: 'webRechargeState',
      desc: '',
      args: [],
    );
  }

  /// `Seller`
  String get webSeller {
    return Intl.message(
      'Seller',
      name: 'webSeller',
      desc: '',
      args: [],
    );
  }

  /// `Select payment method`
  String get webPaymentMethod {
    return Intl.message(
      'Select payment method',
      name: 'webPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Please go to CS2GO APP to send a offer within 5 minutes after payment, and the seller will deliver the items within 12 hours after the offer is sent successfully。`
  String get webPaymentIntroduced {
    return Intl.message(
      'Please go to CS2GO APP to send a offer within 5 minutes after payment, and the seller will deliver the items within 12 hours after the offer is sent successfully。',
      name: 'webPaymentIntroduced',
      desc: '',
      args: [],
    );
  }

  /// `I have paid`
  String get webPaidMyDues {
    return Intl.message(
      'I have paid',
      name: 'webPaidMyDues',
      desc: '',
      args: [],
    );
  }

  /// `Bid`
  String get webWantBid {
    return Intl.message(
      'Bid',
      name: 'webWantBid',
      desc: '',
      args: [],
    );
  }

  /// `Amount payable`
  String get webDealMoney {
    return Intl.message(
      'Amount payable',
      name: 'webDealMoney',
      desc: '',
      args: [],
    );
  }

  /// `[Scan the code to quickly complete verification]`
  String get webScanCode {
    return Intl.message(
      '[Scan the code to quickly complete verification]',
      name: 'webScanCode',
      desc: '',
      args: [],
    );
  }

  /// `Change amount`
  String get changesAmount {
    return Intl.message(
      'Change amount',
      name: 'changesAmount',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get balance {
    return Intl.message(
      'Balance',
      name: 'balance',
      desc: '',
      args: [],
    );
  }

  /// `Click for details`
  String get clickToViewDetails {
    return Intl.message(
      'Click for details',
      name: 'clickToViewDetails',
      desc: '',
      args: [],
    );
  }

  /// `Click here to start parsing 3D`
  String get guideAnalyzing3DTips {
    return Intl.message(
      'Click here to start parsing 3D',
      name: 'guideAnalyzing3DTips',
      desc: '',
      args: [],
    );
  }

  /// `Click the image to view 2D analysis`
  String get guideViewDetailsAnalyzing2DTips {
    return Intl.message(
      'Click the image to view 2D analysis',
      name: 'guideViewDetailsAnalyzing2DTips',
      desc: '',
      args: [],
    );
  }

  /// `Click here for 3D parsing`
  String get guideViewDetailsAnalyzing3DTips {
    return Intl.message(
      'Click here for 3D parsing',
      name: 'guideViewDetailsAnalyzing3DTips',
      desc: '',
      args: [],
    );
  }

  /// `Custom Exterior`
  String get customExterior {
    return Intl.message(
      'Custom Exterior',
      name: 'customExterior',
      desc: '',
      args: [],
    );
  }

  /// `Custom Fade section`
  String get customFadePhase {
    return Intl.message(
      'Custom Fade section',
      name: 'customFadePhase',
      desc: '',
      args: [],
    );
  }

  /// `Lowest price`
  String get lowPrice {
    return Intl.message(
      'Lowest price',
      name: 'lowPrice',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO provide the lowest price`
  String get lowPriceInfo {
    return Intl.message(
      'CS2GO provide the lowest price',
      name: 'lowPriceInfo',
      desc: '',
      args: [],
    );
  }

  /// `3D view`
  String get look3d {
    return Intl.message(
      '3D view',
      name: 'look3d',
      desc: '',
      args: [],
    );
  }

  /// `View item's 3D model directly in the browser`
  String get look3dInfo {
    return Intl.message(
      'View item\'s 3D model directly in the browser',
      name: 'look3dInfo',
      desc: '',
      args: [],
    );
  }

  /// `Step`
  String get step {
    return Intl.message(
      'Step',
      name: 'step',
      desc: '',
      args: [],
    );
  }

  /// `Sign in by Steam`
  String get step1Title {
    return Intl.message(
      'Sign in by Steam',
      name: 'step1Title',
      desc: '',
      args: [],
    );
  }

  /// `Add your Steam trade URL for sellers to ship to your inventory`
  String get step1Info {
    return Intl.message(
      'Add your Steam trade URL for sellers to ship to your inventory',
      name: 'step1Info',
      desc: '',
      args: [],
    );
  }

  /// `Evaluate and select items`
  String get step2Title {
    return Intl.message(
      'Evaluate and select items',
      name: 'step2Title',
      desc: '',
      args: [],
    );
  }

  /// `Select your interested items at CS2GO`
  String get step2Info {
    return Intl.message(
      'Select your interested items at CS2GO',
      name: 'step2Info',
      desc: '',
      args: [],
    );
  }

  /// `Pay for items through multiple ways`
  String get step3Info {
    return Intl.message(
      'Pay for items through multiple ways',
      name: 'step3Info',
      desc: '',
      args: [],
    );
  }

  /// `Delivery by seller`
  String get step4Title {
    return Intl.message(
      'Delivery by seller',
      name: 'step4Title',
      desc: '',
      args: [],
    );
  }

  /// `Supplier will deliver item in 12 hours`
  String get step4Info {
    return Intl.message(
      'Supplier will deliver item in 12 hours',
      name: 'step4Info',
      desc: '',
      args: [],
    );
  }

  /// `Use CS2GO update your skin`
  String get loginIntroduce {
    return Intl.message(
      'Use CS2GO update your skin',
      name: 'loginIntroduce',
      desc: '',
      args: [],
    );
  }

  /// `Why choose CS2GO？`
  String get whycs2go {
    return Intl.message(
      'Why choose CS2GO？',
      name: 'whycs2go',
      desc: '',
      args: [],
    );
  }

  /// `How to buy csgo skin`
  String get buyFlow {
    return Intl.message(
      'How to buy csgo skin',
      name: 'buyFlow',
      desc: '',
      args: [],
    );
  }

  /// `CS2GO is a convenient and safe trading platform`
  String get slogan {
    return Intl.message(
      'CS2GO is a convenient and safe trading platform',
      name: 'slogan',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to CS2GO`
  String get welcomeToCS2GO {
    return Intl.message(
      'Welcome to CS2GO',
      name: 'welcomeToCS2GO',
      desc: '',
      args: [],
    );
  }

  /// `Order detail`
  String get orderInformation {
    return Intl.message(
      'Order detail',
      name: 'orderInformation',
      desc: '',
      args: [],
    );
  }

  /// `Order ID`
  String get orderListNumber {
    return Intl.message(
      'Order ID',
      name: 'orderListNumber',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get refresh {
    return Intl.message(
      'Refresh',
      name: 'refresh',
      desc: '',
      args: [],
    );
  }

  /// `On sale items`
  String get shelvesTasted {
    return Intl.message(
      'On sale items',
      name: 'shelvesTasted',
      desc: '',
      args: [],
    );
  }

  /// `Suggested price`
  String get referencePrices {
    return Intl.message(
      'Suggested price',
      name: 'referencePrices',
      desc: '',
      args: [],
    );
  }

  /// `Fix a price`
  String get fixAPrice {
    return Intl.message(
      'Fix a price',
      name: 'fixAPrice',
      desc: '',
      args: [],
    );
  }

  /// `Off sale items`
  String get shelvesActTasted {
    return Intl.message(
      'Off sale items',
      name: 'shelvesActTasted',
      desc: '',
      args: [],
    );
  }

  /// `Change price`
  String get changeThePrice {
    return Intl.message(
      'Change price',
      name: 'changeThePrice',
      desc: '',
      args: [],
    );
  }

  /// `Cancel the payment`
  String get cancelPay {
    return Intl.message(
      'Cancel the payment',
      name: 'cancelPay',
      desc: '',
      args: [],
    );
  }

  /// `Tips for Payment`
  String get payTips {
    return Intl.message(
      'Tips for Payment',
      name: 'payTips',
      desc: '',
      args: [],
    );
  }

  /// `Is your payment completed?`
  String get doYouPaied {
    return Intl.message(
      'Is your payment completed?',
      name: 'doYouPaied',
      desc: '',
      args: [],
    );
  }

  /// `In the personal center「Buyer center」-「Buy order」can continue to pay`
  String get continuePaymentTip {
    return Intl.message(
      'In the personal center「Buyer center」-「Buy order」can continue to pay',
      name: 'continuePaymentTip',
      desc: '',
      args: [],
    );
  }

  /// `Confirm to cancel`
  String get confirmCancel {
    return Intl.message(
      'Confirm to cancel',
      name: 'confirmCancel',
      desc: '',
      args: [],
    );
  }

  /// `Confirm to pay`
  String get confirmPay {
    return Intl.message(
      'Confirm to pay',
      name: 'confirmPay',
      desc: '',
      args: [],
    );
  }

  /// `Matters need attention`
  String get mattersNeedAttention {
    return Intl.message(
      'Matters need attention',
      name: 'mattersNeedAttention',
      desc: '',
      args: [],
    );
  }

  /// `Please inter your new phone number`
  String get changNewPhone {
    return Intl.message(
      'Please inter your new phone number',
      name: 'changNewPhone',
      desc: '',
      args: [],
    );
  }

  /// `The verification code has been sent to phone`
  String get codeMessage {
    return Intl.message(
      'The verification code has been sent to phone',
      name: 'codeMessage',
      desc: '',
      args: [],
    );
  }

  /// `For your account safety, please verify your ID before change binding`
  String get changeVerify {
    return Intl.message(
      'For your account safety, please verify your ID before change binding',
      name: 'changeVerify',
      desc: '',
      args: [],
    );
  }

  /// `Change phone number`
  String get changePhone {
    return Intl.message(
      'Change phone number',
      name: 'changePhone',
      desc: '',
      args: [],
    );
  }

  /// `Next step`
  String get nextStep {
    return Intl.message(
      'Next step',
      name: 'nextStep',
      desc: '',
      args: [],
    );
  }

  /// `My favorite`
  String get myFavorite {
    return Intl.message(
      'My favorite',
      name: 'myFavorite',
      desc: '',
      args: [],
    );
  }

  /// `Personal center`
  String get personalCenter {
    return Intl.message(
      'Personal center',
      name: 'personalCenter',
      desc: '',
      args: [],
    );
  }

  /// `Powered by Steam. Not affiliated with Valve Corp`
  String get copyright {
    return Intl.message(
      'Powered by Steam. Not affiliated with Valve Corp',
      name: 'copyright',
      desc: '',
      args: [],
    );
  }

  /// `Introduce`
  String get introduce {
    return Intl.message(
      'Introduce',
      name: 'introduce',
      desc: '',
      args: [],
    );
  }

  /// `Mobile phone scanning QR code payment`
  String get scanQRCodeToPay {
    return Intl.message(
      'Mobile phone scanning QR code payment',
      name: 'scanQRCodeToPay',
      desc: '',
      args: [],
    );
  }

  /// `Exterior`
  String get degreeWear {
    return Intl.message(
      'Exterior',
      name: 'degreeWear',
      desc: '',
      args: [],
    );
  }

  /// `Querying`
  String get querying {
    return Intl.message(
      'Querying',
      name: 'querying',
      desc: '',
      args: [],
    );
  }

  /// `Please go to the App to continue to pay`
  String get goAppContinuePay {
    return Intl.message(
      'Please go to the App to continue to pay',
      name: 'goAppContinuePay',
      desc: '',
      args: [],
    );
  }

  /// `4. Please contact customer service in case of any problem in recharging`
  String get rechargeNote4 {
    return Intl.message(
      '4. Please contact customer service in case of any problem in recharging',
      name: 'rechargeNote4',
      desc: '',
      args: [],
    );
  }

  /// `4. Please contact customer service in case of any problem with cash withdrawal`
  String get withdrawNote4 {
    return Intl.message(
      '4. Please contact customer service in case of any problem with cash withdrawal',
      name: 'withdrawNote4',
      desc: '',
      args: [],
    );
  }

  /// `Seller confirmation`
  String get sellerConfirm {
    return Intl.message(
      'Seller confirmation',
      name: 'sellerConfirm',
      desc: '',
      args: [],
    );
  }

  /// `items in stock`
  String get comeinStock {
    return Intl.message(
      'items in stock',
      name: 'comeinStock',
      desc: '',
      args: [],
    );
  }

  /// `Sales statistics in the last 7 days`
  String get salesStatisticsInTheLastSevenDays {
    return Intl.message(
      'Sales statistics in the last 7 days',
      name: 'salesStatisticsInTheLastSevenDays',
      desc: '',
      args: [],
    );
  }

  /// `Please complete the following operations in the APP`
  String get continueInApp {
    return Intl.message(
      'Please complete the following operations in the APP',
      name: 'continueInApp',
      desc: '',
      args: [],
    );
  }

  /// `Download APP`
  String get downloadApp {
    return Intl.message(
      'Download APP',
      name: 'downloadApp',
      desc: '',
      args: [],
    );
  }

  /// `Open Order`
  String get revealOrders {
    return Intl.message(
      'Open Order',
      name: 'revealOrders',
      desc: '',
      args: [],
    );
  }

  /// `Open Store`
  String get turnonShop {
    return Intl.message(
      'Open Store',
      name: 'turnonShop',
      desc: '',
      args: [],
    );
  }

  /// `Seller's offer`
  String get sellerTradeoffer {
    return Intl.message(
      'Seller\'s offer',
      name: 'sellerTradeoffer',
      desc: '',
      args: [],
    );
  }

  /// `Buyer confirmation`
  String get buyerConfirm {
    return Intl.message(
      'Buyer confirmation',
      name: 'buyerConfirm',
      desc: '',
      args: [],
    );
  }

  /// `About us`
  String get aboutUs {
    return Intl.message(
      'About us',
      name: 'aboutUs',
      desc: '',
      args: [],
    );
  }

  /// `Cookie policy`
  String get cookiePolicy {
    return Intl.message(
      'Cookie policy',
      name: 'cookiePolicy',
      desc: '',
      args: [],
    );
  }

  /// `The balance is obtained by recharging and can only be used for item purchase, not withdrawal`
  String get balanceDesc {
    return Intl.message(
      'The balance is obtained by recharging and can only be used for item purchase, not withdrawal',
      name: 'balanceDesc',
      desc: '',
      args: [],
    );
  }

  /// `Include balance of purchase order in progress`
  String get balanceFrozenUsDesc {
    return Intl.message(
      'Include balance of purchase order in progress',
      name: 'balanceFrozenUsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Bind to the Steam`
  String get bindSteam {
    return Intl.message(
      'Bind to the Steam',
      name: 'bindSteam',
      desc: '',
      args: [],
    );
  }

  /// `Cancel order`
  String get cancelOrder {
    return Intl.message(
      'Cancel order',
      name: 'cancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `{minutes} after the order is established, you can cancel the order. Please wait patiently for the seller to deliver.`
  String cancelOrderTips(Object minutes) {
    return Intl.message(
      '$minutes after the order is established, you can cancel the order. Please wait patiently for the seller to deliver.',
      name: 'cancelOrderTips',
      desc: '',
      args: [minutes],
    );
  }

  /// `After confirmation, you need to manually cancel the transaction quotation. If the cancellation is successful, change the order status and refund.`
  String get cancelOrderConfirmTips {
    return Intl.message(
      'After confirmation, you need to manually cancel the transaction quotation. If the cancellation is successful, change the order status and refund.',
      name: 'cancelOrderConfirmTips',
      desc: '',
      args: [],
    );
  }

  /// `Wait`
  String get waitingMore {
    return Intl.message(
      'Wait',
      name: 'waitingMore',
      desc: '',
      args: [],
    );
  }

  /// `Status will update in several minutes`
  String get reminderDelay {
    return Intl.message(
      'Status will update in several minutes',
      name: 'reminderDelay',
      desc: '',
      args: [],
    );
  }

  /// `expired`
  String get expired {
    return Intl.message(
      'expired',
      name: 'expired',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get cancelled {
    return Intl.message(
      'Cancelled',
      name: 'cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation applied`
  String get cancelling {
    return Intl.message(
      'Cancellation applied',
      name: 'cancelling',
      desc: '',
      args: [],
    );
  }

  /// `We need your Steam transaction link to send you the items you purchased`
  String get tipsUserBindTradeUrl {
    return Intl.message(
      'We need your Steam transaction link to send you the items you purchased',
      name: 'tipsUserBindTradeUrl',
      desc: '',
      args: [],
    );
  }

  /// `Check`
  String get check {
    return Intl.message(
      'Check',
      name: 'check',
      desc: '',
      args: [],
    );
  }

  /// `Inventory has been published`
  String get inventoryOpen {
    return Intl.message(
      'Inventory has been published',
      name: 'inventoryOpen',
      desc: '',
      args: [],
    );
  }

  /// `Inventory not disclosed`
  String get inventoryClose {
    return Intl.message(
      'Inventory not disclosed',
      name: 'inventoryClose',
      desc: '',
      args: [],
    );
  }

  /// `Buyer cancels order`
  String get buyerCancelOrder {
    return Intl.message(
      'Buyer cancels order',
      name: 'buyerCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `You have cancelled the order`
  String get youCancelOrder {
    return Intl.message(
      'You have cancelled the order',
      name: 'youCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Seller cancels order`
  String get sellerCancelOrder {
    return Intl.message(
      'Seller cancels order',
      name: 'sellerCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Buyer has applied for cancellation`
  String get cancellingByBuyer {
    return Intl.message(
      'Buyer has applied for cancellation',
      name: 'cancellingByBuyer',
      desc: '',
      args: [],
    );
  }

  /// `The seller has applied for cancellation`
  String get cancellingBySeller {
    return Intl.message(
      'The seller has applied for cancellation',
      name: 'cancellingBySeller',
      desc: '',
      args: [],
    );
  }

  /// `We will help you apply for cancellation of the order. If the order is successfully cancelled, it will be closed and refunded to the balance. Please be patient`
  String get cancelOrderDidSummitTips {
    return Intl.message(
      'We will help you apply for cancellation of the order. If the order is successfully cancelled, it will be closed and refunded to the balance. Please be patient',
      name: 'cancelOrderDidSummitTips',
      desc: '',
      args: [],
    );
  }

  /// `No results`
  String get checkNothing {
    return Intl.message(
      'No results',
      name: 'checkNothing',
      desc: '',
      args: [],
    );
  }

  /// `The selected items have been cleared`
  String get selectionCleaned {
    return Intl.message(
      'The selected items have been cleared',
      name: 'selectionCleaned',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get reset {
    return Intl.message(
      'Reset',
      name: 'reset',
      desc: '',
      args: [],
    );
  }

  /// `A total of {count} pieces, pre revenue {amount}`
  String sellEarningsTips(Object count, Object amount) {
    return Intl.message(
      'A total of $count pieces, pre revenue $amount',
      name: 'sellEarningsTips',
      desc: '',
      args: [count, amount],
    );
  }

  /// `Set Price`
  String get setPrice {
    return Intl.message(
      'Set Price',
      name: 'setPrice',
      desc: '',
      args: [],
    );
  }

  /// `Confirm on sale`
  String get confirmSell {
    return Intl.message(
      'Confirm on sale',
      name: 'confirmSell',
      desc: '',
      args: [],
    );
  }

  /// `Merge`
  String get merge {
    return Intl.message(
      'Merge',
      name: 'merge',
      desc: '',
      args: [],
    );
  }

  /// `Split`
  String get split {
    return Intl.message(
      'Split',
      name: 'split',
      desc: '',
      args: [],
    );
  }

  /// `Merchant Center`
  String get mineMenuItemTitleMerchantSet {
    return Intl.message(
      'Merchant Center',
      name: 'mineMenuItemTitleMerchantSet',
      desc: '',
      args: [],
    );
  }

  /// `Screen`
  String get screenBtn {
    return Intl.message(
      'Screen',
      name: 'screenBtn',
      desc: '',
      args: [],
    );
  }

  /// `Maximum discount`
  String get maximumDiscount {
    return Intl.message(
      'Maximum discount',
      name: 'maximumDiscount',
      desc: '',
      args: [],
    );
  }

  /// `The store is offline, and new items cannot be put on sale. Please open the store status and put on sale again.`
  String get cannotSellWhenShopOffline {
    return Intl.message(
      'The store is offline, and new items cannot be put on sale. Please open the store status and put on sale again.',
      name: 'cannotSellWhenShopOffline',
      desc: '',
      args: [],
    );
  }

  /// `Steam suggested price`
  String get steamReferencePrice {
    return Intl.message(
      'Steam suggested price',
      name: 'steamReferencePrice',
      desc: '',
      args: [],
    );
  }

  /// `Current version`
  String get currentVersionNumber {
    return Intl.message(
      'Current version',
      name: 'currentVersionNumber',
      desc: '',
      args: [],
    );
  }

  /// `New version and update`
  String get newEditionUpdateText {
    return Intl.message(
      'New version and update',
      name: 'newEditionUpdateText',
      desc: '',
      args: [],
    );
  }

  /// `New version available`
  String get newVersion {
    return Intl.message(
      'New version available',
      name: 'newVersion',
      desc: '',
      args: [],
    );
  }

  /// `No new version`
  String get oldVersion {
    return Intl.message(
      'No new version',
      name: 'oldVersion',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message(
      'Today',
      name: 'today',
      desc: '',
      args: [],
    );
  }

  /// `Yesterday`
  String get yesterday {
    return Intl.message(
      'Yesterday',
      name: 'yesterday',
      desc: '',
      args: [],
    );
  }

  /// `The seller needs to ensure that the printing information of the items on sale is consistent with the inventory, and scraping the printing before shipment will lead to the account being banned`
  String get stickerConfirmTips {
    return Intl.message(
      'The seller needs to ensure that the printing information of the items on sale is consistent with the inventory, and scraping the printing before shipment will lead to the account being banned',
      name: 'stickerConfirmTips',
      desc: '',
      args: [],
    );
  }

  /// `Don't prompt again`
  String get noNext {
    return Intl.message(
      'Don\'t prompt again',
      name: 'noNext',
      desc: '',
      args: [],
    );
  }

  /// `Reconfirm`
  String get reconfirm {
    return Intl.message(
      'Reconfirm',
      name: 'reconfirm',
      desc: '',
      args: [],
    );
  }

  /// `Go to Market`
  String get commonBtnTitleToMarketShort {
    return Intl.message(
      'Go to Market',
      name: 'commonBtnTitleToMarketShort',
      desc: '',
      args: [],
    );
  }

  /// `After confirmation, we will apply to cancel the order. If the cancellation is successful, we will change the order status and refund.`
  String get cancelDQFOrderConfirmTips {
    return Intl.message(
      'After confirmation, we will apply to cancel the order. If the cancellation is successful, we will change the order status and refund.',
      name: 'cancelDQFOrderConfirmTips',
      desc: '',
      args: [],
    );
  }

  /// `Recommended pricing`
  String get recommendPrice {
    return Intl.message(
      'Recommended pricing',
      name: 'recommendPrice',
      desc: '',
      args: [],
    );
  }

  /// `Steam pricing`
  String get steamPrice {
    return Intl.message(
      'Steam pricing',
      name: 'steamPrice',
      desc: '',
      args: [],
    );
  }

  /// `Ultra low price pricing`
  String get lowestPrice {
    return Intl.message(
      'Ultra low price pricing',
      name: 'lowestPrice',
      desc: '',
      args: [],
    );
  }

  /// `Steam original price`
  String get steamOriginPrice {
    return Intl.message(
      'Steam original price',
      name: 'steamOriginPrice',
      desc: '',
      args: [],
    );
  }

  /// `Fast selling price`
  String get fastestSellPrice {
    return Intl.message(
      'Fast selling price',
      name: 'fastestSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `Faster selling price`
  String get fasterSellPrice {
    return Intl.message(
      'Faster selling price',
      name: 'fasterSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `Normal selling price`
  String get normalSellPrice {
    return Intl.message(
      'Normal selling price',
      name: 'normalSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `Slow selling price`
  String get slowerSellPrice {
    return Intl.message(
      'Slow selling price',
      name: 'slowerSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `Very slow selling price`
  String get slowestSellPrice {
    return Intl.message(
      'Very slow selling price',
      name: 'slowestSellPrice',
      desc: '',
      args: [],
    );
  }

  /// `Account balance (THB)`
  String get accountBalanceSymbol {
    return Intl.message(
      'Account balance (THB)',
      name: 'accountBalanceSymbol',
      desc: '',
      args: [],
    );
  }

  /// `Frozen balance (THB)`
  String get accountFrozenSymbol {
    return Intl.message(
      'Frozen balance (THB)',
      name: 'accountFrozenSymbol',
      desc: '',
      args: [],
    );
  }

  /// `Automatic Receipt Description`
  String get autoReceiveGoodsDescription {
    return Intl.message(
      'Automatic Receipt Description',
      name: 'autoReceiveGoodsDescription',
      desc: '',
      args: [],
    );
  }

  /// `After automatic receipt is enabled, the order system that the seller sends an offer will automatically receive goods`
  String get autoReceiveGoodsDialogTip {
    return Intl.message(
      'After automatic receipt is enabled, the order system that the seller sends an offer will automatically receive goods',
      name: 'autoReceiveGoodsDialogTip',
      desc: '',
      args: [],
    );
  }

  /// `Automatic receipt`
  String get autoReceiveGoods {
    return Intl.message(
      'Automatic receipt',
      name: 'autoReceiveGoods',
      desc: '',
      args: [],
    );
  }

  /// `I'll think about it again`
  String get iwantMoreThink {
    return Intl.message(
      'I\'ll think about it again',
      name: 'iwantMoreThink',
      desc: '',
      args: [],
    );
  }

  /// `Set Now`
  String get settingNow {
    return Intl.message(
      'Set Now',
      name: 'settingNow',
      desc: '',
      args: [],
    );
  }

  /// `After the order is opened, the seller does not need to manually receive the offer. The system automatically receives the items. After the steam login fails, it will automatically close.`
  String get autoReceiveGoodsTips {
    return Intl.message(
      'After the order is opened, the seller does not need to manually receive the offer. The system automatically receives the items. After the steam login fails, it will automatically close.',
      name: 'autoReceiveGoodsTips',
      desc: '',
      args: [],
    );
  }

  /// `In order to notify you of the transaction message in a more timely manner, please go to the system settings to allow notification`
  String get guideOpenNoticeByReject {
    return Intl.message(
      'In order to notify you of the transaction message in a more timely manner, please go to the system settings to allow notification',
      name: 'guideOpenNoticeByReject',
      desc: '',
      args: [],
    );
  }

  /// `Transaction message push`
  String get tradeNoticePush {
    return Intl.message(
      'Transaction message push',
      name: 'tradeNoticePush',
      desc: '',
      args: [],
    );
  }

  /// `The visited page does not exist`
  String get visitedPageDoesNotExist {
    return Intl.message(
      'The visited page does not exist',
      name: 'visitedPageDoesNotExist',
      desc: '',
      args: [],
    );
  }

  /// `Receipt order`
  String get receiveGoodsOrder {
    return Intl.message(
      'Receipt order',
      name: 'receiveGoodsOrder',
      desc: '',
      args: [],
    );
  }

  /// `Shipping Order`
  String get sellGoodsOrder {
    return Intl.message(
      'Shipping Order',
      name: 'sellGoodsOrder',
      desc: '',
      args: [],
    );
  }

  /// `The following offer has been completed or invalid`
  String get orderExpiredOrFinished {
    return Intl.message(
      'The following offer has been completed or invalid',
      name: 'orderExpiredOrFinished',
      desc: '',
      args: [],
    );
  }

  /// `1. Please check the steam registration date when confirming the token.`
  String get tradeOfferCenterTip1 {
    return Intl.message(
      '1. Please check the steam registration date when confirming the token.',
      name: 'tradeOfferCenterTip1',
      desc: '',
      args: [],
    );
  }

  /// `2. There will be a delay in the offer test. Please wait patiently after the processing is completed`
  String get tradeOfferCenterTip2 {
    return Intl.message(
      '2. There will be a delay in the offer test. Please wait patiently after the processing is completed',
      name: 'tradeOfferCenterTip2',
      desc: '',
      args: [],
    );
  }

  /// `Auto processing of all offers`
  String get autoProcessAllTradeOffer {
    return Intl.message(
      'Auto processing of all offers',
      name: 'autoProcessAllTradeOffer',
      desc: '',
      args: [],
    );
  }

  /// `Offer has been processed, please wait for status update`
  String get tradeOfferHandledPleaseWaitUpdate {
    return Intl.message(
      'Offer has been processed, please wait for status update',
      name: 'tradeOfferHandledPleaseWaitUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Please go to Steam APP to confirm this offer and carefully check the buyer's Steam registration time`
  String get pleaseGoSteamConfirmBuyersJoinTime {
    return Intl.message(
      'Please go to Steam APP to confirm this offer and carefully check the buyer\'s Steam registration time',
      name: 'pleaseGoSteamConfirmBuyersJoinTime',
      desc: '',
      args: [],
    );
  }

  /// `Offer processing`
  String get tradeOfferHandle {
    return Intl.message(
      'Offer processing',
      name: 'tradeOfferHandle',
      desc: '',
      args: [],
    );
  }

  /// `Processing offer`
  String get tradeOffersProcessing {
    return Intl.message(
      'Processing offer',
      name: 'tradeOffersProcessing',
      desc: '',
      args: [],
    );
  }

  /// `Terminate offer`
  String get abortAllTradeOfferProcessing {
    return Intl.message(
      'Terminate offer',
      name: 'abortAllTradeOfferProcessing',
      desc: '',
      args: [],
    );
  }

  /// `Terminating offer, please wait`
  String get abortTradeOfferPleaseWait {
    return Intl.message(
      'Terminating offer, please wait',
      name: 'abortTradeOfferPleaseWait',
      desc: '',
      args: [],
    );
  }

  /// `Redeem record`
  String get recordExchange {
    return Intl.message(
      'Redeem record',
      name: 'recordExchange',
      desc: '',
      args: [],
    );
  }

  /// `Redeem Code`
  String get redeemCode {
    return Intl.message(
      'Redeem Code',
      name: 'redeemCode',
      desc: '',
      args: [],
    );
  }

  /// `Confirm redeem`
  String get exchangeSubmit {
    return Intl.message(
      'Confirm redeem',
      name: 'exchangeSubmit',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the redeem code`
  String get pleaseExchangeCode {
    return Intl.message(
      'Please enter the redeem code',
      name: 'pleaseExchangeCode',
      desc: '',
      args: [],
    );
  }

  /// `Take out the items`
  String get takeOutaccessories {
    return Intl.message(
      'Take out the items',
      name: 'takeOutaccessories',
      desc: '',
      args: [],
    );
  }

  /// `Removing`
  String get takeOut {
    return Intl.message(
      'Removing',
      name: 'takeOut',
      desc: '',
      args: [],
    );
  }

  /// `Expired`
  String get haveExpired {
    return Intl.message(
      'Expired',
      name: 'haveExpired',
      desc: '',
      args: [],
    );
  }

  /// `Redemption succeeded`
  String get successfulExchange {
    return Intl.message(
      'Redemption succeeded',
      name: 'successfulExchange',
      desc: '',
      args: [],
    );
  }

  /// `Take it out to Steam`
  String get takeOutSteam {
    return Intl.message(
      'Take it out to Steam',
      name: 'takeOutSteam',
      desc: '',
      args: [],
    );
  }

  /// `The offer is being sent to your steam account. Please respond in time after sending.`
  String get takeOutTitle {
    return Intl.message(
      'The offer is being sent to your steam account. Please respond in time after sending.',
      name: 'takeOutTitle',
      desc: '',
      args: [],
    );
  }

  /// `I got it!`
  String get IKnow {
    return Intl.message(
      'I got it!',
      name: 'IKnow',
      desc: '',
      args: [],
    );
  }

  /// `Automatic receipt is closed`
  String get autoReceiveDisabled {
    return Intl.message(
      'Automatic receipt is closed',
      name: 'autoReceiveDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Auto Receipt Enabled`
  String get autoReceiveEnabled {
    return Intl.message(
      'Auto Receipt Enabled',
      name: 'autoReceiveEnabled',
      desc: '',
      args: [],
    );
  }

  /// `Please scan the QR code, download the CS2GO APP, click "Settings" in the "offer Center" at the top right of the mall, open the automatic receipt function, and update the steam cookie information.`
  String get autoReceiveGoAppTips {
    return Intl.message(
      'Please scan the QR code, download the CS2GO APP, click "Settings" in the "offer Center" at the top right of the mall, open the automatic receipt function, and update the steam cookie information.',
      name: 'autoReceiveGoAppTips',
      desc: '',
      args: [],
    );
  }

  /// `Redeem Code`
  String get exchangeCode {
    return Intl.message(
      'Redeem Code',
      name: 'exchangeCode',
      desc: '',
      args: [],
    );
  }

  /// `You currently have ({count}) offers to be received waiting to be processed. Please process them as soon as possible.`
  String youHaveSellTradeOfferNeedsHandle(Object count) {
    return Intl.message(
      'You currently have ($count) offers to be received waiting to be processed. Please process them as soon as possible.',
      name: 'youHaveSellTradeOfferNeedsHandle',
      desc: '',
      args: [count],
    );
  }

  /// `You currently have ({count}) offers to be received waiting to be processed. Please process them as soon as possible.`
  String youHaveBuyTradeOfferNeedsHandle(Object count) {
    return Intl.message(
      'You currently have ($count) offers to be received waiting to be processed. Please process them as soon as possible.',
      name: 'youHaveBuyTradeOfferNeedsHandle',
      desc: '',
      args: [count],
    );
  }

  /// `Auto Pop-Up`
  String get autoOpen {
    return Intl.message(
      'Auto Pop-Up',
      name: 'autoOpen',
      desc: '',
      args: [],
    );
  }

  /// `The offer center will pop up automatically when the current offer to be shipped or received`
  String get tradeOfferCenterAutoOpenTip {
    return Intl.message(
      'The offer center will pop up automatically when the current offer to be shipped or received',
      name: 'tradeOfferCenterAutoOpenTip',
      desc: '',
      args: [],
    );
  }

  /// `Do It Now`
  String get handleNow {
    return Intl.message(
      'Do It Now',
      name: 'handleNow',
      desc: '',
      args: [],
    );
  }

  /// `No need to confirm the registration date when receiving items`
  String get receiveGoodsNoConfirmSteamJoinTime {
    return Intl.message(
      'No need to confirm the registration date when receiving items',
      name: 'receiveGoodsNoConfirmSteamJoinTime',
      desc: '',
      args: [],
    );
  }

  /// `Removal failed`
  String get failureExchange {
    return Intl.message(
      'Removal failed',
      name: 'failureExchange',
      desc: '',
      args: [],
    );
  }

  /// `Removed`
  String get takenOut {
    return Intl.message(
      'Removed',
      name: 'takenOut',
      desc: '',
      args: [],
    );
  }

  /// `Join Steam`
  String get joinedSteam {
    return Intl.message(
      'Join Steam',
      name: 'joinedSteam',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited heroes`
  String get noLimitHero {
    return Intl.message(
      'Unlimited heroes',
      name: 'noLimitHero',
      desc: '',
      args: [],
    );
  }

  /// `Please check the buyer's date one by one to avoid fraud.`
  String get confirmSteamJoinTimeTip {
    return Intl.message(
      'Please check the buyer\'s date one by one to avoid fraud.',
      name: 'confirmSteamJoinTimeTip',
      desc: '',
      args: [],
    );
  }

  /// `All Games`
  String get allGame {
    return Intl.message(
      'All Games',
      name: 'allGame',
      desc: '',
      args: [],
    );
  }

  /// `Hot`
  String get hotProduct {
    return Intl.message(
      'Hot',
      name: 'hotProduct',
      desc: '',
      args: [],
    );
  }

  /// `Discount`
  String get discountLoans {
    return Intl.message(
      'Discount',
      name: 'discountLoans',
      desc: '',
      args: [],
    );
  }

  /// `Sell`
  String get allSelling {
    return Intl.message(
      'Sell',
      name: 'allSelling',
      desc: '',
      args: [],
    );
  }

  /// `Special area for agents`
  String get agentSpecialArea {
    return Intl.message(
      'Special area for agents',
      name: 'agentSpecialArea',
      desc: '',
      args: [],
    );
  }

  /// `Music kit audition`
  String get musicKitAudition {
    return Intl.message(
      'Music kit audition',
      name: 'musicKitAudition',
      desc: '',
      args: [],
    );
  }

  /// `Click to view`
  String get clickToView {
    return Intl.message(
      'Click to view',
      name: 'clickToView',
      desc: '',
      args: [],
    );
  }

  /// `Click to audition`
  String get clickToAudition {
    return Intl.message(
      'Click to audition',
      name: 'clickToAudition',
      desc: '',
      args: [],
    );
  }

  /// `Increase list`
  String get rankingIncrease {
    return Intl.message(
      'Increase list',
      name: 'rankingIncrease',
      desc: '',
      args: [],
    );
  }

  /// `Decline list`
  String get rankingDecrease {
    return Intl.message(
      'Decline list',
      name: 'rankingDecrease',
      desc: '',
      args: [],
    );
  }

  /// `Steam Discount List`
  String get rankingSteamDiscount {
    return Intl.message(
      'Steam Discount List',
      name: 'rankingSteamDiscount',
      desc: '',
      args: [],
    );
  }

  /// `Music kit area`
  String get musicBoxSpecialArea {
    return Intl.message(
      'Music kit area',
      name: 'musicBoxSpecialArea',
      desc: '',
      args: [],
    );
  }

  /// `The music kit will replace all the music in the game and can be analyzed with all the players who play with you. Music kits are divided into ordinary music kits and StatTrak™ Music kits, both are the same style. The difference is StatTrak ™ 's music kit has ™ Technology, which can track several statistics when the owner equips. This item records the number of official competitive MVPs.`
  String get musicBoxSpecialAreaIntro {
    return Intl.message(
      'The music kit will replace all the music in the game and can be analyzed with all the players who play with you. Music kits are divided into ordinary music kits and StatTrak™ Music kits, both are the same style. The difference is StatTrak ™ \'s music kit has ™ Technology, which can track several statistics when the owner equips. This item records the number of official competitive MVPs.',
      name: 'musicBoxSpecialAreaIntro',
      desc: '',
      args: [],
    );
  }

  /// `Artist`
  String get artist {
    return Intl.message(
      'Artist',
      name: 'artist',
      desc: '',
      args: [],
    );
  }

  /// `Function under development`
  String get functionUnderDevelopment {
    return Intl.message(
      'Function under development',
      name: 'functionUnderDevelopment',
      desc: '',
      args: [],
    );
  }

  /// `Seckill venue`
  String get secondKillVenue {
    return Intl.message(
      'Seckill venue',
      name: 'secondKillVenue',
      desc: '',
      args: [],
    );
  }

  /// `Go to the venue`
  String get goMeeting {
    return Intl.message(
      'Go to the venue',
      name: 'goMeeting',
      desc: '',
      args: [],
    );
  }

  /// `From End`
  String get endDistance {
    return Intl.message(
      'From End',
      name: 'endDistance',
      desc: '',
      args: [],
    );
  }

  /// `Rush to buy`
  String get rushPurchase {
    return Intl.message(
      'Rush to buy',
      name: 'rushPurchase',
      desc: '',
      args: [],
    );
  }

  /// `Start after`
  String get startLater {
    return Intl.message(
      'Start after',
      name: 'startLater',
      desc: '',
      args: [],
    );
  }

  /// `This item has been purchased by {name}`
  String purchaser(Object name) {
    return Intl.message(
      'This item has been purchased by $name',
      name: 'purchaser',
      desc: '',
      args: [name],
    );
  }

  /// `Sold out`
  String get outPrint {
    return Intl.message(
      'Sold out',
      name: 'outPrint',
      desc: '',
      args: [],
    );
  }

  /// `Sold`
  String get soldOut {
    return Intl.message(
      'Sold',
      name: 'soldOut',
      desc: '',
      args: [],
    );
  }

  /// `your invitation code：{code}`
  String yourInviteCode(Object code) {
    return Intl.message(
      'your invitation code：$code',
      name: 'yourInviteCode',
      desc: '',
      args: [code],
    );
  }

  /// `your invitation link：{url}`
  String yourInviteUrl(Object url) {
    return Intl.message(
      'your invitation link：$url',
      name: 'yourInviteUrl',
      desc: '',
      args: [url],
    );
  }

  /// `{number} items in total`
  String totalGoodsNumber(Object number) {
    return Intl.message(
      '$number items in total',
      name: 'totalGoodsNumber',
      desc: '',
      args: [number],
    );
  }

  /// `Differential list`
  String get maxPriceDifference {
    return Intl.message(
      'Differential list',
      name: 'maxPriceDifference',
      desc: '',
      args: [],
    );
  }

  /// `Within 3 days`
  String get withIn3Days {
    return Intl.message(
      'Within 3 days',
      name: 'withIn3Days',
      desc: '',
      args: [],
    );
  }

  /// `Within 7 days`
  String get withIn7Days {
    return Intl.message(
      'Within 7 days',
      name: 'withIn7Days',
      desc: '',
      args: [],
    );
  }

  /// `Within 30 days`
  String get withIn30Days {
    return Intl.message(
      'Within 30 days',
      name: 'withIn30Days',
      desc: '',
      args: [],
    );
  }

  /// `vs`
  String get compareShort {
    return Intl.message(
      'vs',
      name: 'compareShort',
      desc: '',
      args: [],
    );
  }

  /// `Lower price`
  String get todayGoodPrice {
    return Intl.message(
      'Lower price',
      name: 'todayGoodPrice',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get lookAll {
    return Intl.message(
      'View All',
      name: 'lookAll',
      desc: '',
      args: [],
    );
  }

  /// `Find the best price for you here`
  String get usHomeIntroduce {
    return Intl.message(
      'Find the best price for you here',
      name: 'usHomeIntroduce',
      desc: '',
      args: [],
    );
  }

  /// `View more`
  String get lookMore {
    return Intl.message(
      'View more',
      name: 'lookMore',
      desc: '',
      args: [],
    );
  }

  /// `Relative to {name}`
  String beRelativeToUsedForPriceRelations(Object name) {
    return Intl.message(
      'Relative to $name',
      name: 'beRelativeToUsedForPriceRelations',
      desc: '',
      args: [name],
    );
  }

  /// `Welcome to CS2GO`
  String get welcomeCs2goCookie {
    return Intl.message(
      'Welcome to CS2GO',
      name: 'welcomeCs2goCookie',
      desc: '',
      args: [],
    );
  }

  /// `We use cookies and technical tools to analyze the traffic of this website and enhance your experience. If you prohibit cookies, it will not affect the normal operation of the website,`
  String get cookieTitle {
    return Intl.message(
      'We use cookies and technical tools to analyze the traffic of this website and enhance your experience. If you prohibit cookies, it will not affect the normal operation of the website,',
      name: 'cookieTitle',
      desc: '',
      args: [],
    );
  }

  /// `However, you may not be able to use all the features of the website.`
  String get cookieFeature {
    return Intl.message(
      'However, you may not be able to use all the features of the website.',
      name: 'cookieFeature',
      desc: '',
      args: [],
    );
  }

  /// `For more information, see our {userAgreement}&{privacyPolicy} and {cookiePolicy}`
  String moreInformation(
      Object userAgreement, Object privacyPolicy, Object cookiePolicy) {
    return Intl.message(
      'For more information, see our $userAgreement&$privacyPolicy and $cookiePolicy',
      name: 'moreInformation',
      desc: '',
      args: [userAgreement, privacyPolicy, cookiePolicy],
    );
  }

  /// `Allow cookies`
  String get allowCookie {
    return Intl.message(
      'Allow cookies',
      name: 'allowCookie',
      desc: '',
      args: [],
    );
  }

  /// `Prohibit Cookies`
  String get banCookie {
    return Intl.message(
      'Prohibit Cookies',
      name: 'banCookie',
      desc: '',
      args: [],
    );
  }

  /// `User Agreement`
  String get cookieUserAgreement {
    return Intl.message(
      'User Agreement',
      name: 'cookieUserAgreement',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get cookiePrivacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'cookiePrivacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Cookie Policy`
  String get cookiePolicys {
    return Intl.message(
      'Cookie Policy',
      name: 'cookiePolicys',
      desc: '',
      args: [],
    );
  }

  /// `1. No charge from CS2GO for each recharge`
  String get rechargeNote1Us {
    return Intl.message(
      '1. No charge from CS2GO for each recharge',
      name: 'rechargeNote1Us',
      desc: '',
      args: [],
    );
  }

  /// `2. Each recharge limit is {min} - {max} USD`
  String rechargeNote2Us(Object min, Object max) {
    return Intl.message(
      '2. Each recharge limit is $min - $max USD',
      name: 'rechargeNote2Us',
      desc: '',
      args: [min, max],
    );
  }

  /// `3. The balance cannot be withdrawn`
  String get rechargeNote3Us {
    return Intl.message(
      '3. The balance cannot be withdrawn',
      name: 'rechargeNote3Us',
      desc: '',
      args: [],
    );
  }

  /// `Bind successfully`
  String get bindingSucceeded {
    return Intl.message(
      'Bind successfully',
      name: 'bindingSucceeded',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the correct invitation code`
  String get pleaseEnterTheCorrectInvitationCode {
    return Intl.message(
      'Please enter the correct invitation code',
      name: 'pleaseEnterTheCorrectInvitationCode',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get totalPrice {
    return Intl.message(
      'Amount',
      name: 'totalPrice',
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
