import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/view_state_model.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'custom_refresh_need_login_footer.dart';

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
      this.emptyShowImg,
      this.errorShowStr,
      this.errorShowImg,
      this.showNeedLoginFooter = false})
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

  // 无数据时的错误图片
  final AssetGenImage? emptyShowImg;

  // 加载出错时的错误信息
  final String? errorShowStr;

  // 加载出错时的错误图片
  final AssetGenImage? errorShowImg;

  // 是否展示引导登录的Footer
  final bool? showNeedLoginFooter;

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
      header: const CustomRefreshHeader(),
      footer: widget.showNeedLoginFooter == true
          ? const CustomRefreshNeedLoginFooter(
              loadStyle: LoadStyle.ShowAlways,
            )
          : const ClassicFooter(
              loadStyle: LoadStyle.ShowAlways,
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
        // 代码进行的刷新，没有触发下拉刷新，此时需要显示刷新状态
        return showPlaceholderLoading(
            context: context, hidden: widget.controller.isRefresh);
      } else if (widget.stateModel.isEmpty) {
        return showPlaceholderEmpty(
            context: context,
            showImg: widget.emptyShowImg,
            showText: widget.emptyShowStr);
      } else if (widget.stateModel.isError) {
        return showPlaceholderError(
            context: context,
            showImg: widget.errorShowImg,
            showText: widget.errorShowStr,
            onTap: widget.onRefresh);
      }
    }
    return Container();
  }
}
