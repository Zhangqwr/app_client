/*
关注单品的Model（需要在本地全局保持最新数据）
 */
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class FollowMarketIdsModel extends ViewStateRefreshListModel<String> {
  @override
  Future<List<String>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getMeApi();
    Response<PackListStr> resp = await api.followMarketIdList();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!.asList();
    }
    return [];
  }

  /*
  单品是否收藏
   */
  bool isFollowed({String? appAsset}) {
    if (appAsset == null || appAsset.isEmpty) {
      return false;
    }
    bool hadFollow = list.contains(appAsset);
    return hadFollow;
  }

  /*
  更新单个物品的收藏状态
   */
  void uploadMarketCollectState(String? appAsset, bool flag) {
    if (appAsset == null || appAsset.isEmpty) {
      return;
    }
    var lastedSet = list.toSet();
    if (flag) {
      lastedSet.add(appAsset);
    } else {
      lastedSet.remove(appAsset);
    }
    list = lastedSet.toList();
    notifyListeners();
  }

  /*
  自定义刷新方法
  init 是否页面初始化时调用的（如果不延时，在initState里调用，会出现错误：setState() or markNeedsBuild() called during build.）
   */
  void customRefresh({bool init = false}) {
    Future.delayed(Duration(milliseconds: init == true ? 100 : 0), () {
      refresh();
    });
  }
}

late final FollowMarketIdsModel overallFollowMarketIdsModel =
    FollowMarketIdsModel();
