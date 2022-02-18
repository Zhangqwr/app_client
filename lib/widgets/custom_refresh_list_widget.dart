import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/provider/view_state_model.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/*
封装刷新组件
 */

/// 自定义无返回值方法
typedef CustomVoidCallback = void Function();

class CustomRefreshListWidget extends StatefulWidget {
  const CustomRefreshListWidget(
      {Key? key,
      required this.productRealWidget,
      required this.itemCount,
      required this.stateModel,
      required this.controller,
      this.onRefresh,
      this.onLoading,
      this.forbidPullUp,
      this.emptyShowStr,
      this.errorShowStr})
      : super(key: key);

  // 提供真实需要展示的Widget
  final Widget Function() productRealWidget;

  // 列表Item数量
  final int itemCount;

  // 需要从中读取数据加载的状态
  final ViewStateModel stateModel;

  // 刷新控制器
  final RefreshController controller;

  // 刷新回调方法
  final CustomVoidCallback? onRefresh;

  // 加载更多回调方法
  final CustomVoidCallback? onLoading;

  // 禁止上拉加载
  final bool? forbidPullUp;

  // 无数据时的提示信息
  final String? emptyShowStr;

  // 加载出错时的错误信息
  final String? errorShowStr;

  @override
  _CustomRefreshListWidgetState createState() =>
      _CustomRefreshListWidgetState();
}

class _CustomRefreshListWidgetState extends State<CustomRefreshListWidget> {
  // 是否允许上拉加载
  bool get enablePullUp {
    if (widget.forbidPullUp == true) {
      return false;
    }
    if (widget.itemCount > 0) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: widget.controller,
      header: CustomRefreshHeader(),
      footer: ClassicFooter(
        loadStyle: LoadStyle.ShowWhenLoading,
      ),
      enablePullUp: enablePullUp,
      // 是否需要上拉加载
      onRefresh: widget.onRefresh,
      onLoading: widget.onLoading,
      child: buildContentWidget(context),
    );
  }

  /// 创建具体的内容视图列表
  Widget buildContentWidget(BuildContext context) {
    if (widget.itemCount > 0) {
      return widget.productRealWidget();
    } else {
      if (widget.stateModel.isBusy) {
        List<Widget> widgets = [];
        // 代码进行的刷新，没有触发下拉刷新，此时需要显示刷新状态
        if (!widget.controller.isRefresh) {
          widgets.add(CircularProgressIndicator(
            color: AppColors.primaryYellow,
          ));
        }
        return buildCustomWidgetContainer(widgets);
      } else if (widget.stateModel.isEmpty) {
        return buildEmptyWidget();
      } else if (widget.stateModel.isError) {
        return buildErrorWidget();
      }
    }
    return Container();
  }

  /// 无数据视图
  Widget buildEmptyWidget() {
    return buildCustomWidgetContainer([
      Image(
        width: 100,
        image: ExactAssetImage(Assets.images.empty.path),
        fit: BoxFit.cover,
      ),
      SizedBox(
        height: 10,
      ),
      Text("${widget.emptyShowStr != null ? widget.emptyShowStr : "暂无内容"}")
    ]);
  }

  /// 错误视图
  Widget buildErrorWidget() {
    return buildCustomWidgetContainer([
      Image(
        width: 100,
        image: ExactAssetImage(Assets.images.noNetwork.path),
        fit: BoxFit.cover,
      ),
      SizedBox(
        height: 10,
      ),
      Text(
          "${widget.errorShowStr != null ? widget.errorShowStr : "当前网络不给力，请检查网络或点击刷新"}")
    ], onTap: widget.onRefresh);
  }

  /// 创建自定义视图的容器
  Widget buildCustomWidgetContainer(List<Widget> children,
      {GestureTapCallback? onTap}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: SizedBox(),
            flex: 1,
          ),
          ...children,
          Expanded(
            child: SizedBox(),
            flex: 2,
          ),
        ],
      ),
    );
  }
}
