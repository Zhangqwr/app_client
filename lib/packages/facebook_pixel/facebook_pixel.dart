import 'package:js/js.dart';

@JS('fbq')
external void _fbq(String type, String name, Map<String, dynamic>? data);

class FacebookPixel {
  /// 完成注册
  void logCompletedRegistration({
    String? contentName,
  }) {
    _fbq('track', 'CompleteRegistration', {"content_name": contentName});
  }

  /// 开始结账
  void logInitiatedCheckout({
    double? totalPrice,
    String? currency,
  }) {
    _fbq('track', 'InitiateCheckout', {
      "currency": currency,
      "value": totalPrice,
    });
  }

  /// 购买成功
  logPurchase({
    required double amount,
    required String currency,
    required String id,
  }) {
    _fbq('track', 'Purchase', {
      "currency": currency,
      "value": amount,
      "content_type": "product",
      "content_ids": [id],
    });
  }

  /// 查看Spu
  logViewSpu(String id) {
    _fbq('track', 'ViewContent', {
      "content_ids": [id],
      "content_type": "product_group",
    });
  }

  /// 查看Sku
  logViewSku(String id) {
    _fbq('track', 'ViewContent', {
      "content_ids": [id],
      "content_type": "product",
    });
  }

  /// 自定义事件
  void logEvent(String eventName, Map<String, dynamic>? params) {
    _fbq("trackCustom", eventName, params);
  }
}
