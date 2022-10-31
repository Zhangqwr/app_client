import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/facebook_pixel/facebook_pixel.dart';
import 'package:cs2go_app/packages/gtag/index.dart' as gtag;
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_tag_manager/google_tag_manager.dart' as gtm;
import 'package:rangers_applog_flutter_plugin/rangers_applog_flutter_plugin.dart';

part 'event_tracker_buy.dart';
part 'event_tracker_collect.dart';
part 'event_tracker_common.dart';
part 'event_tracker_common_filter.dart';
part 'event_tracker_home.dart';
part 'event_tracker_inventory.dart';
part 'event_tracker_login.dart';
part 'event_tracker_market.dart';
part 'event_tracker_order.dart';
part 'event_tracker_register.dart';
part 'event_tracker_selling.dart';
part 'event_tracker_setting.dart';
part 'event_tracker_share.dart';
part 'event_tracker_type.dart';
part 'event_tracker_want.dart';

/// 事件打点工具类
class EventTracker {
  /// 只支持iOS、Android
  /// https://pub.dev/packages/facebook_app_events
  static final facebookAppEvents = FacebookAppEvents();

  static final facebookPixel = FacebookPixel();

  /// 支持iOS、Android、web
  /// https://pub.dev/packages/firebase_analytics
  static final firebaseAnalytics = FirebaseAnalytics.instance;

  /// 统一事件上报
  static unifiedReporting(String eventName, Map<String, dynamic>? params,
      {bool reportToFacebook = true, bool reportToFirebase = true}) async {
    if (kIsWeb) {
      gtm.pushEvent(eventName, data: params ?? {});
      if (reportToFacebook) {
        facebookPixel.logEvent(eventName, params);
      }
    }
    if (!kIsWeb) {
      RangersApplogFlutterPlugin.onEventV3(eventName, params ?? {});
      if (reportToFacebook) {
        facebookAppEvents.logEvent(name: eventName, parameters: params);
      }
    }
    if (reportToFirebase) {
      firebaseAnalytics.logEvent(name: eventName, parameters: params);
    }
  }

  /// 更新事件打点的用户标识
  static updateDataRangersUserUniqueId() async {
    // 设置用户真实的业务 id
    if (defaultUserModel.hasUser) {
      if (!kIsWeb) {
        RangersApplogFlutterPlugin.setUserUniqueId(
            defaultUserModel.user?.id.toString());

        /// facebook 使用steamId标识用户
        facebookAppEvents.setUserID(defaultUserModel.user!.steamId);
      }
      firebaseAnalytics.setUserId(id: defaultUserModel.user!.steamId);
    } else {
      if (!kIsWeb) {
        RangersApplogFlutterPlugin.setUserUniqueId(null);
        facebookAppEvents.clearUserID();
      }
      firebaseAnalytics.setUserId(id: null);
    }
  }

  /// 根据具体价格格式化价格区间
  /// 具体价格
  static String formatPriceSection(double? price) {
    if (price == null) {
      return '';
    }
    String result = '';
    if (price < 100) {
      result = '0~100';
    } else if (price < 300) {
      result = '100~300';
    } else if (price < 600) {
      result = '300~600';
    } else if (price < 2000) {
      result = '600~2000';
    } else if (price < 5000) {
      result = '2000~5000';
    } else if (price < 20000) {
      result = '5000~20000';
    } else if (price < 100000) {
      result = '20000~100000';
    } else if (price < 300000) {
      result = '100000~300000';
    } else if (price < 600000) {
      result = '300000~600000';
    } else {
      result = '600000~∞';
    }
    return result;
  }
}
