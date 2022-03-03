import 'package:cs2go_app/utils/log_utils.dart';
import 'package:logger/logger.dart';

import 'view_state_model.dart';

/// 基于
abstract class ViewStateListModel<T> extends ViewStateModel {
  /// 页面数据
  List<T> list = [];
  static Logger logger = Logger();

  /// 第一次进入页面loading skeleton
  initData() async {
    logger.i("initData ");
    // setBusy();
    await refresh(init: true);
  }

  // 下拉刷新
  refresh({bool init = false}) async {
    try {
      logger.i("refresh ");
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

  onCompleted(List<T> data) {}
}
