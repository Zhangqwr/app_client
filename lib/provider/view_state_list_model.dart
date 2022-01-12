import 'package:app_client/utils/log_utils.dart';

import 'view_state_model.dart';

/// 基于
abstract class ViewStateListModel<T> extends ViewStateModel {
  /// 页面数据
  List<T> list = [];

  /// 第一次进入页面loading skeleton
  initData() async {
    Log.info("initData ");
    // setBusy();
    await refresh(init: true);
  }

  // 下拉刷新
  refresh({bool init = false}) async {
    try {
      Log.info("refresh ");
      List<T> data = await loadData();
      if (data.isEmpty) {
        list.clear();
        setEmpty();
      } else {
        onCompleted(data);
        list.clear();
        list.addAll(data);
        setIdle();
      }
    } catch (e) {
      if (init) list.clear();
    }
  }

  // 加载数据
  Future<List<T>> loadData();

  onCompleted(List<T> data) {

  }
}
