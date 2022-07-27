library app_dialog;

import 'dart:async';
import 'dart:ui';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/app_main/my_app.dart';
import 'package:cs2go_app/pages/app_main/root_tabs_page.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

part './dialog.dart';

part './dialog_action.dart';

part './dialog_statistic_item.dart';

const double _defaultSectionMargin = 17;

/// 自定义的全屏Dialog
class AppDialog<T> {
  /// 使用默认样式的标题文字
  final String? title;

  /// 标题颜色。默认 color333。设置之后标题不再支持 {} 高亮
  final Color? titleColor;

  /// 完全自定义的标题组件
  final Widget? titleWidget;

  /// 使用默认样式的内容。{highlight} 会被高亮显示。
  final String? content;

  /// 完全自定义的内容。这些内容会放在Column容器中
  final List<Widget>? contentWidgets;

  /// [content]中被高亮文字的样式
  final TextStyle? contentHighlightStyle;

  /// 动作按钮
  final List<Widget> actions;

  /// 完全自定义的动作按钮
  final Widget? actionWidget;

  /// 处于动作按钮底部的自定义组件。默认为空。
  final Widget? footer;

  /// 点击空白位置消失
  final bool barrierDismissible;

  /// 延迟的弹出的时间。默认不延迟
  final Duration? delayed;

  /// 默认的延迟时间
  static Duration defaultDelay = const Duration(milliseconds: 250);

  /// 构造器负责收集参数
  AppDialog({
    this.titleWidget,
    this.title,
    this.titleColor,
    this.contentWidgets,
    this.content,
    this.actions = const [],
    this.contentHighlightStyle,
    this.actionWidget,
    this.footer,
    this.barrierDismissible = true,
    this.delayed,
  });

  AppDialog.successful({
    this.title,
    this.titleWidget,
    this.content,
    this.contentWidgets,
    this.contentHighlightStyle,
    this.actions = const [],
    this.actionWidget,
    this.footer,
    this.barrierDismissible = true,
    this.delayed,
  }) : titleColor = AppColors.okGreen;

  AppDialog.failed({
    this.title,
    this.titleWidget,
    this.content,
    this.contentWidgets,
    this.contentHighlightStyle,
    this.actions = const [],
    this.actionWidget,
    this.footer,
    this.barrierDismissible = true,
    this.delayed,
  }) : titleColor = AppColors.alarmRed;

  /// 创建SimpleDialog，并显示。
  /// 在需要移除时，调用AppDialog.dismiss(context, returnValue);
  Future<T?> present(BuildContext context) async {
    if (delayed != null) {
      await Future.delayed(delayed!);
    }
    return showDialog<T>(
      context: commonGlobalKey.currentContext!,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => barrierDismissible, // 允许点击空白位置消失，那么就允许返回按钮
          child: _buildDialog(),
        );
      },
    );
  }

  /// 使用统一的关闭入口，便于维护
  static dismiss<T>(BuildContext context, [T? result]) {
    Navigator.of(commonGlobalKey.currentContext!).pop<T>(result);
  }

  Widget _buildDialog() {
    List<Widget> children = [];
    final title = _buildTitleWidget();
    final content = _buildContentWidget();
    final actions = _buildActionsWidget();

    /// 内容
    if (content != null) {
      children.add(content);
    }

    /// 间隙
    if (content != null && actions != null) {
      children.add(const SizedBox(height: _defaultSectionMargin));
    }

    /// 操作按钮
    if (actions != null) {
      children.add(actions);
    }

    /// footer
    if (footer != null) {
      children.add(footer ?? Container());
    }

    return MockSimpleDialog(
      title: title,
      contentPadding: children.isNotEmpty
          ? EdgeInsets.only(
              left: Dimens.screenPadding,
              right: Dimens.screenPadding,
              top: title == null ? _defaultSectionMargin : 0,
              bottom: _defaultSectionMargin,
            )
          : EdgeInsets.zero,
      children: children.isNotEmpty ? children : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      titlePadding: const EdgeInsets.only(
        left: Dimens.screenPadding,
        right: Dimens.screenPadding,
        top: _defaultSectionMargin,
        bottom: Dimens.gap8,
      ),
    );
  }

  /// 构建标题组件
  Widget? _buildTitleWidget() {
    if (titleWidget != null) {
      return titleWidget;
    }
    if (title != null) {
      return Center(
        child: RichTextBuilder.build(
          title!,
          bold: true,
          fontSize: 16,
          highlightFontSize: 16,
          color: titleColor ?? AppColors.color333,
          highlightColor: titleColor ?? AppColors.primaryYellow,
          highlightBold: true,
        ),
      );
    }
    return null;
  }

  /// 构建内容组件
  Widget? _buildContentWidget() {
    if (contentWidgets != null) {
      return Column(
        children: contentWidgets ?? [],
      );
    }
    if (content != null) {
      return RichText(
        text: TextSpan(
          children: (content ?? '')
              .splitMap<InlineSpan>(
                RegExp(r'\{.+?\}'),
                onMatch: (m) => TextSpan(
                  text: m.replaceAll(RegExp(r'[{}]'), ''),
                  style: contentHighlightStyle ??
                      const TextStyle(
                          color: AppColors.primaryYellow, fontSize: 13),
                ),
                onNonMatch: (n) => TextSpan(
                  text: n,
                  style:
                      const TextStyle(color: AppColors.color333, fontSize: 13),
                ),
              )
              .toList(),
        ),
      );
    }
    return null;
  }

  /// 构建操作按钮
  Widget? _buildActionsWidget() {
    if (actionWidget != null) {
      return actionWidget ?? Container();
    }
    List<Widget> children = [];
    for (int i = 0; i < actions.length; ++i) {
      final widget = Flexible(
        child: actions[i],
      );
      children.add(widget);
      if (i != actions.length - 1) {
        children.add(const SizedBox(width: 12));
      }
    }
    return children.isNotEmpty ? Row(children: children) : null;
  }
}
