part of 'event_tracker.dart';

/// 购买相关的打点
extension EventTrackerBuy on EventTracker {
  /// 点击购买
  static clickMallSellingBuyBtn(
      {required PageNameEnum fromPage,
      required String? hashName,
      required String? weaponType,
      required bool hadLogin}) async {
    if (hashName != null) {
      EventTracker.unifiedReporting('click_mall_selling_buy_btn', {
        'hash_name': hashName,
        'weapon_type': weaponType ?? '',
        'login_state': hadLogin ? '已登录' : '未登录',
        'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      });
    }
  }

  /// 点击购买失败
  /// reason 失败原因
  static clickMallSellingBuyFail({String? reason}) {
    if (reason != null && reason.isNotEmpty) {
      EventTracker.unifiedReporting('click_mall_selling_buy_fail', {
        'check_fail_reason': reason,
      });
    }
  }

  /// 支付弹窗展示
  static payPanelShow(PageNameEnum fromPage, double price) async {
    EventTracker.unifiedReporting('pay_panel_show', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'price_section': EventTracker.formatPriceSection(price)
    });
  }

  /// 【弹窗】点击确认支付
  static payPanelConfirm(
      PageNameEnum fromPage, String payType, double price) async {
    EventTracker.unifiedReporting(
      'pay_panel_confirm',
      {
        'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
        'pay_type': payType,
        'price_section': EventTracker.formatPriceSection(price)
      },
      reportToFacebook: false,
      reportToFirebase: false,
    );
    if (!kIsWeb) {
      EventTracker.facebookAppEvents.logInitiatedCheckout(
        totalPrice: price,
        currency: defaultUserModel.currency(),
        contentType: payType,
      );
    } else {
      EventTracker.facebookPixel.logInitiatedCheckout(
        totalPrice: price,
        currency: defaultUserModel.currency(),
      );
    }
    EventTracker.firebaseAnalytics.logBeginCheckout(
      value: price,
      currency: defaultUserModel.currency(),
    );
  }

  /// 支付成功
  static paySuccess(double price, String asset, bool isDQF) {
    String currency = defaultUserModel.currency();
    EventTracker.unifiedReporting(
        "pay_success", {"price": price, "currency": currency},
        reportToFacebook: false);
    if (!kIsWeb) {
      EventTracker.facebookAppEvents.logPurchase(
        amount: price,
        currency: defaultUserModel.currency(),
        parameters: {
          "asset": asset,
          "dqf": isDQF,
        },
      );
    } else {
      EventTracker.facebookPixel.logPurchase(
          amount: price,
          currency: defaultUserModel.currency(),
          contentType: isDQF ? "DQF" : "");
    }
    EventTracker.firebaseAnalytics.logPurchase(
      value: price,
      currency: currency,
      items: [
        AnalyticsEventItem(
          itemId: asset,
          itemBrand: isDQF ? "DQF" : "Seller",
        )
      ],
    );
  }

  /// 【弹窗】余额不足点击充值
  static payPanelRecharge(PageNameEnum fromPage) async {
    EventTracker.unifiedReporting('pay_panel_recharge',
        {'from_page': PageNameEnumExtension.getPageNameByCode(fromPage)});
  }

  /// Steam Cookie失效（购买前条件判断）
  static buySteamCookieInvalid() async {
    EventTracker.unifiedReporting('buy_steam_cookie_invalid', null);
  }
}
