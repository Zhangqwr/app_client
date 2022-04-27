import 'package:cs2go_app/provider/view_state_list_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/skeleton.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

typedef ViewStateRefreshListModelHook = void Function();

class SteamInventoryPickerModelHooks {
  /// 触发刷新之前的回调
  ViewStateRefreshListModelHook? beforeRefresh;

  /// 刷新完成后的回调
  ViewStateRefreshListModelHook? afterRefresh;

  /// 触发加载更多之前的回调
  ViewStateRefreshListModelHook? beforeLoadMore;

  /// 刷新完成后的回调
  ViewStateRefreshListModelHook? afterLoadMore;
}

/// 基于
abstract class ViewStateRefreshListModel<T> extends ViewStateListModel<T> {
  /// 分页第一页页码
  static const int defaultInitPageNum = 1;

  /// 分页条目数量
  static const int defaultPageSize = 20;

  /// 分页大小，便于子类重写
  int get pageSize => ViewStateRefreshListModel.defaultPageSize;

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  RefreshController get refreshController => _refreshController;

  /// 当前页码
  int _currentPageNum = defaultInitPageNum;

  /// 触发刷新之前的回调
  ViewStateRefreshListModelHook? beforeRefresh;

  /// 刷新完成后的回调
  ViewStateRefreshListModelHook? afterRefresh;

  /// 触发加载更多之前的回调
  ViewStateRefreshListModelHook? beforeLoadMore;

  /// 刷新完成后的回调
  ViewStateRefreshListModelHook? afterLoadMore;

  /// 下拉刷新
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  @override
  Future<List<T>> refresh({bool init = false}) async {
    beforeRefresh?.call();
    try {
      _currentPageNum = defaultInitPageNum;
      if (init) {
        setBusy2();
      } else {
        setBusy();
      }

      var data = await loadData(pageNum: defaultInitPageNum);
      if (data.isEmpty) {
        refreshController.refreshCompleted(resetFooterState: true);
        refreshController.loadNoData();
        list.clear();
        setEmpty();
      } else {
        onCompleted(data);
        list.clear();
        list.addAll(data);
        refreshController.refreshCompleted();
        // 小于分页的数量,禁止上拉加载更多
        if (data.length < pageSize) {
          refreshController.loadNoData();
        } else {
          //防止上次上拉加载更多失败,需要重置状态
          refreshController.loadComplete();
        }
        setIdle();
      }
      return data;
    } catch (e) {
      /// 页面已经加载了数据,如果刷新报错,不应该直接跳转错误页面
      /// 而是显示之前的页面数据.给出错误提示
      Log.d(e.toString());
      if (init) list.clear();
      setError();
      refreshController.refreshFailed();
      return List.empty();
    } finally {
      afterRefresh?.call();
    }
  }

  /// 上拉加载更多
  Future<List<T>> loadMore() async {
    beforeLoadMore?.call();
    try {
      var data = await loadData(pageNum: ++_currentPageNum);
      if (data.isEmpty) {
        _currentPageNum--;
        refreshController.loadNoData();
      } else {
        onCompleted(data);
        list.addAll(data);
        if (data.length < pageSize) {
          refreshController.loadNoData();
        } else {
          refreshController.loadComplete();
        }
        notifyListeners();
      }
      return data;
    } catch (e) {
      _currentPageNum--;
      refreshController.loadFailed();
      return List.empty();
    } finally {
      afterLoadMore?.call();
    }
  }

  // 加载数据
  @override
  Future<List<T>> loadData({int pageNum = 1});

  /*
  清理数据
   */
  void clearListData() {
    list.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }
}

class RefresherFooter extends StatelessWidget {
  const RefresherFooter({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return const ClassicFooter();
  }
}

class CoinRankingListItemSkeleton extends StatelessWidget {
  const CoinRankingListItemSkeleton({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BottomBorderDecoration(),
      child: ListTile(
          dense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          title: Row(children: const <Widget>[
            SkeletonBox(width: 20, height: 10),
            SizedBox(width: 20),
            SkeletonBox(width: 250, height: 10)
          ]),
          trailing: const SkeletonBox(width: 20, height: 10)),
    );
  }
}
