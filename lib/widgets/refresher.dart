import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

typedef RefresherBodyBuilder<ListModel> = Widget Function(
    BuildContext context, ListModel model);

typedef RefresherVoidCallback = Function();

/// 统一的刷新组件。具有默认的刷新、空视图、错误视图。
/// 需要配置依赖的 ViewStateRefreshListModel
class Refresher<Element, ListModel extends ViewStateRefreshListModel<Element>>
    extends StatelessWidget {
  /// 默认的header，字体偏灰
  static Widget? get header =>
      kIsWeb ? const ClassicHeader() : const CustomRefreshHeader();

  /// 亮色header，字体白色
  static Widget? get lightHeader => kIsWeb
      ? const ClassicHeader(
          textStyle: TextStyle(color: Colors.white),
          idleIcon: const Icon(Icons.arrow_downward, color: Colors.white),
          releaseIcon: const Icon(Icons.refresh, color: Colors.white),
          completeIcon: const Icon(Icons.done, color: Colors.white),
          failedIcon: const Icon(Icons.error, color: Colors.white),
        )
      : const CustomRefreshHeader();

  const Refresher(
      {Key? key,
      required this.model,
      required this.builder,
      this.onRefresh,
      this.onLoadMore})
      : super(key: key);

  /// 刷新依赖的model
  final ListModel model;

  /// [model]对应的widget builder
  final RefresherBodyBuilder<ListModel> builder;

  final RefresherVoidCallback? onRefresh;
  final RefresherVoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<ListModel>(
      model: model,
      onModelReady: (ListModel model) {
        model.initData();
      },
      builder: (BuildContext context, ListModel model, Widget? child) {
        return SmartRefresher(
          enablePullUp: true,
          controller: model.refreshController,
          header: header,
          footer: const ClassicFooter(loadStyle: LoadStyle.ShowWhenLoading),
          onRefresh: () {
            model.refresh();
            if (onRefresh != null) {
              onRefresh!();
            }
          },
          onLoading: () {
            model.loadMore();
            if (onLoadMore != null) {
              onLoadMore!();
            }
          },
          child: _buildContent(context),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    if (model.list.isNotEmpty) {
      return builder(context, model);
    }

    if (model.isBusy) {
      return showPlaceholderLoading(
          context: context, hidden: model.refreshController.isRefresh);
    }

    if (model.isError) {
      return showPlaceholderError(
        context: context,
        onTap: () {
          model.refresh();
          if (onRefresh != null) {
            onRefresh!();
          }
        },
      );
    }
    return showPlaceholderEmpty(
      context: context,
    );
  }
}
