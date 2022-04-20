import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:rangers_applog_flutter_plugin/rangers_applog_flutter_plugin.dart';

part 'event_tracker_common.dart';
part 'event_tracker_setting.dart';

/// 事件打点工具类
class EventTracker {
  /// 统一事件上报
  static unifiedReporting(
      String eventName, Map<String, dynamic>? params) async {
    RangersApplogFlutterPlugin.onEventV3(eventName, params ?? {});
  }

  /// 更新事件打点的用户标识
  static updateDataRangersUserUniqueId() async {
    // 设置用户真实的业务 id
    if (defaultUserModel.hasUser) {
      RangersApplogFlutterPlugin.setUserUniqueId(
          defaultUserModel.user?.id.toString());
    } else {
      RangersApplogFlutterPlugin.setUserUniqueId(null);
    }
  }
}
