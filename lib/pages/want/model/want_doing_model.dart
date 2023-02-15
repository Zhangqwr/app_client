import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class WantDoingModel extends ViewStateRefreshListModel<Wanted> {
  @override

  /// 搜索关键字
  // ignore: override_on_non_overriding_member
  String? keyword;

  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    /// TODO: 接口添加gameId支持
    final api = BaseNetWork.instance.openapi.getWantedApi();
    final resp = await api.wantedMine(
        appId: defaultGameSelectStore.currentGame.id,
        status: 1,
        keyword: keyword,
        page: pageNum);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// ignore: body_might_complete_normally_nullable
Future<List<WantedSummary>?> summaryStatistics() async {
  final api = BaseNetWork.instance.openapi.getWantedApi();
  try {
    final Response<PackListAppModelsSchemasWantedWantedSummary> res =
        await api.myWantedSummary();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!.toList();
      return data;
    }
  } catch (e) {
    Log.d(e.toString());
  }
}
