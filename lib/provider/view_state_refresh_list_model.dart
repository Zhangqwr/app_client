import 'dart:async';

import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/events/logout_event.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/view_state_list_model.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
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

// StreamSubscription<LoginEvent>? _loginSubscription;
// @override
// void initState() {
//   super.initState();
//   _loginSubscription = eventBusUtil.on<LoginEvent>((event) {
//     onUserLogin(event.user);
//   });
// }
//
// @override
// void dispose() {
//   _loginSubscription?.cancel();
//   super.dispose();
// }

/// 基于
abstract class ViewStateRefreshListModel<T> extends ViewStateListModel<T> {
  /// 分页第一页页码
  static const int defaultInitPageNum = 1;

  /// 分页条目数量
  static const int defaultPageSize = 20;

  /// 分页大小，便于子类重写
  int get pageSize => ViewStateRefreshListModel.defaultPageSize;

  /// 加载更多时是否需要登录，便于子类重写
  bool get loadMoreNeedLogin => false;

  /// SmartRefresher有关的刷新控制器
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

  StreamSubscription<LoginEvent>? _loginSubscription;
  StreamSubscription<LogoutEvent>? _logoutSubscription;

  // 是否展示引导登录的Footer
  bool get showNeedLoginFooter {
    return loadMoreNeedLogin == true && !defaultUserModel.login();
  }

  ViewStateRefreshListModel() {
    if (loadMoreNeedLogin == true) {
      loadMoreFinished();
      _loginSubscription = eventBusUtil.on<LoginEvent>((event) {
        loadMoreFinished();
        notifyListeners();
      });
      _logoutSubscription = eventBusUtil.on<LogoutEvent>((event) {
        loadMoreFinished();
        notifyListeners();
      });
    }
  }

  /// 上拉加载，加载结束，设置Footer状态（需要引导登录时优先处理）
  /// error 加载出错
  /// noMore 没有更多数据
  void loadMoreFinished({bool error = false, bool noMore = false}) {
    if (showNeedLoginFooter) {
      refreshController.loadNoData();
    } else if (noMore) {
      refreshController.loadNoData();
    } else if (error) {
      refreshController.refreshFailed();
    } else {
      refreshController.loadComplete();
    }
  }

  /// 下拉刷新
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  @override
  Future<List<T>> refresh({bool init = false}) async {
    beforeRefresh?.call();
    try {
      if (init) {
        setBusy2();
      } else {
        setBusy();
      }
      const tempCurrentPageNum = defaultInitPageNum;
      var data = await loadData(pageNum: tempCurrentPageNum);
      _currentPageNum = tempCurrentPageNum;
      if (data.isEmpty) {
        refreshController.refreshCompleted();
        loadMoreFinished(noMore: true);
        list.clear();
        onCompleted(data);
        setEmpty();
      } else {
        list.clear();
        list.addAll(data);
        onCompleted(data);
        refreshController.refreshCompleted();
        // 小于分页的数量,禁止上拉加载更多
        if (data.length < pageSize) {
          loadMoreFinished(noMore: true);
        } else {
          //防止上次上拉加载更多失败,需要重置状态
          loadMoreFinished();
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
      final tempCurrentPageNum = _currentPageNum + 1;
      var data = await loadData(pageNum: tempCurrentPageNum);
      if (data.isEmpty) {
        onCompleted(data);
        loadMoreFinished(noMore: true);
      } else {
        _currentPageNum = tempCurrentPageNum;
        list.addAll(data);
        onCompleted(data);
        if (data.length < pageSize) {
          loadMoreFinished(noMore: true);
        } else {
          loadMoreFinished();
        }
        notifyListeners();
      }
      return data;
    } catch (e) {
      loadMoreFinished(error: true);
      return List.empty();
    } finally {
      afterLoadMore?.call();
    }
  }

  // 加载数据(子类需要覆写)
  @override
  Future<List<T>> loadData({int pageNum = 1});

  /*
  清理数据
   */
  void clearListData() {
    list.clear();
    loadMoreFinished();
    notifyListeners();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _loginSubscription?.cancel();
    _logoutSubscription?.cancel();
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
