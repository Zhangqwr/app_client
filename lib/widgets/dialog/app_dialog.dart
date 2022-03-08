library app_dialog;

import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

part './dialog_action.dart';
part './dialog_statistic_item.dart';

/// 自定义的全屏Dialog
class AppDialog<T> {
  /// 使用默认样式的标题文字
  final String? title;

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

  final bool barrierDismissible;

  /// 构造器负责收集参数
  AppDialog({
    this.titleWidget,
    this.title,
    this.contentWidgets,
    this.content,
    this.actions = const [],
    this.contentHighlightStyle,
    this.actionWidget,
    this.footer,
    this.barrierDismissible = true,
  });

  /// 创建SimpleDialog，并显示。
  /// 在需要移除时，调用Navigator.pop(context, returnValue);
  present(BuildContext context) {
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
      children.add(const SizedBox(height: 24));
    }

    /// 操作按钮
    if (actions != null) {
      children.add(actions);
    }

    /// footer
    if (footer != null) {
      children.add(footer ?? Container());
    }

    double sectionPadding = 24;
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        return SimpleDialog(
          title: title,
          contentPadding: children.isNotEmpty
              ? EdgeInsets.only(
                  left: Dimens.gap15,
                  right: Dimens.gap15,
                  top: title == null ? sectionPadding : 0,
                  bottom: sectionPadding,
                )
              : EdgeInsets.zero,
          children: children.isNotEmpty ? children : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          titlePadding: EdgeInsets.symmetric(
              horizontal: Dimens.gap15, vertical: sectionPadding),
        );
      },
    );
  }

  /// 构建标题组件
  Widget? _buildTitleWidget() {
    if (titleWidget != null) {
      return titleWidget;
    }
    if (title != null) {
      return Center(
        child: Text(
          title ?? '',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
                          color: AppColors.primaryYellow, fontSize: 12),
                ),
                onNonMatch: (n) => TextSpan(
                  text: n,
                  style:
                      const TextStyle(color: Color(0xff333333), fontSize: 12),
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
