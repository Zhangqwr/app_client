part of 'event_tracker.dart';

/// 饰品详情相关的打点
extension EventTrackerSku on EventTracker {
  /// 点击3D解析
  static click3DAnalysis(
      BuildContext context, String? hashName, String? weaponType) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('click_3D_analysis', {
      'path_from': path_from,
      'hash_name': hashName ?? '',
      'weapon_type': weaponType ?? '',
    });
  }

  /// 查看3D解析
  static look3DAnalysis(
      BuildContext context, String? hashName, String? weaponType) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('look_3D_analysis', {
      'path_from': path_from,
      'hash_name': hashName ?? '',
      'weapon_type': weaponType ?? '',
    });
  }

  /// 查看2D解析
  static look2DAnalysis(
      BuildContext context, String? hashName, String? weaponType) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('look_2D_analysis', {
      'path_from': path_from,
      'hash_name': hashName ?? '',
      'weapon_type': weaponType ?? '',
    });
  }
}
