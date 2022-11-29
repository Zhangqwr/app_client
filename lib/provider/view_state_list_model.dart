import 'view_state_model.dart';

/// 基于
abstract class ViewStateListModel<T> extends ViewStateModel {
  /// 页面数据
  List<T> list = [];

  /// 第一次进入页面loading skeleton
  initData() async {
    // setBusy();
    await refresh(init: true);
  }

  // 下拉刷新
  refresh({bool init = false}) async {
    try {
      List<T> data = await loadData();
      if (data.isEmpty) {
        list.clear();
        onCompleted(data);
        setEmpty();
      } else {
        list.clear();
        list.addAll(data);
        onCompleted(data);
        setIdle();
      }
    } catch (e) {
      if (init) list.clear();
    }
  }

  // 加载数据
  Future<List<T>> loadData();

  // 加载完数据，返回本次新增的数据（在list更新完再回调，没有数据返回空列表）
  onCompleted(List<T> data) {}
}
