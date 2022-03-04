import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

class AppDialogAction extends StatefulWidget {
  /// 按钮显示的静态文字
  final String title;

  /// 文字颜色
  final Color titleColor;

  /// 背景色
  final Color backgroundColor;

  /// 点击回调
  final VoidCallback? onTap;

  /// 动态控制是否可用
  final BehaviorSubject<bool>? enabled;

  /// 动态标题。优先级高于[title]
  final BehaviorSubject<String>? dynamicTitle;

  /// 动态内容。若动态标题不满足需求，可以使用。优先级高于[dynamicTitle]
  final BehaviorSubject<Widget>? dynamicContent;

  const AppDialogAction({
    Key? key,
    required this.title,
    required this.titleColor,
    required this.backgroundColor,
    this.onTap,
    this.enabled,
    this.dynamicTitle,
    this.dynamicContent,
  }) : super(key: key);

  /// 创建黄色底的"确认"样式
  const AppDialogAction.confirm({
    Key? key,
    this.title = "确认",
    this.onTap,
    this.enabled,
    this.dynamicTitle,
    this.dynamicContent,
  })  : titleColor = const Color(0xFF181723),
        backgroundColor = const Color(0xFFFEC030),
        super(key: key);

  /// 创建灰色底的"取消"样式
  const AppDialogAction.cancel({
    Key? key,
    this.title = '取消',
    this.onTap,
    this.enabled,
    this.dynamicTitle,
    this.dynamicContent,
  })  : titleColor = const Color(0xFF64696E),
        backgroundColor = const Color(0xFFF1F2F2),
        super(key: key);

  @override
  _AppDialogActionState createState() => _AppDialogActionState();

  /// 创建默认的确认组件
  static Widget buildConfirmWidget({
    String title = '确认',
    Color color = const Color(0xFF181723),
  }) {
    return Text(
      title,
      style: TextStyle(
        color: color,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// 创建默认的加载视图
  static Widget buildLoadingWidget({
    Color color = const Color(0xFF181723),
  }) {
    return const SizedBox(
      width: 21,
      height: 21,
      child: CircularProgressIndicator(
        color: Color(0xFF181723),
        strokeWidth: 2,
      ),
    );
  }
}

class _AppDialogActionState extends State<AppDialogAction> {
  StreamSubscription<bool>? _enabledToken;

  bool get _enabled => widget.enabled?.value ?? true;

  StreamSubscription<String>? _titleToken;

  String get _title => widget.dynamicTitle?.value ?? widget.title;

  StreamSubscription<Widget>? _contentToken;

  Color get _backgroundColor => _enabled
      ? widget.backgroundColor
      : widget.backgroundColor.withOpacity(0.5);

  Color get _titleColor =>
      _enabled ? widget.titleColor : widget.titleColor.withOpacity(0.5);

  Widget get _contentWidget =>
      widget.dynamicContent?.value ??
      AppDialogAction.buildConfirmWidget(title: _title, color: _titleColor);

  @override
  void initState() {
    super.initState();
    _updateListeners();
  }

  _updateListeners() {
    _enabledToken?.cancel();
    _enabledToken = widget.enabled?.listen((event) {
      setState(() {});
    });

    _titleToken?.cancel();
    _titleToken = widget.dynamicTitle?.listen((value) {
      setState(() {});
    });

    _contentToken?.cancel();
    _contentToken = widget.dynamicContent?.listen((value) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _enabledToken?.cancel();
    _titleToken?.cancel();
    _contentToken?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ret = Ink(
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: const BorderRadius.all(
          Radius.circular(4),
        ),
      ),
      child: InkWell(
        borderRadius: const BorderRadius.all(
          Radius.circular(4),
        ),
        splashColor: _backgroundColor,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: _contentWidget,
          ),
        ),
        onTap: widget.onTap,
      ),
    );
    if (!_enabled) {
      return AbsorbPointer(
        child: ret,
      );
    }
    return ret;
  }
}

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
                  left: Dimens.gap_dp15,
                  right: Dimens.gap_dp15,
                  top: title == null ? sectionPadding : 0,
                  bottom: sectionPadding,
                )
              : EdgeInsets.zero,
          children: children.isNotEmpty ? children : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          titlePadding: EdgeInsets.symmetric(
              horizontal: Dimens.gap_dp15, vertical: sectionPadding),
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

class AppDialogDemoPage extends StatelessWidget {
  AppDialogDemoPage({Key? key}) : super(key: key);

  final _enabledSubject = BehaviorSubject<bool>.seeded(true);
  final _actionTitleSubject = BehaviorSubject<String>.seeded('确认true');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('全屏弹窗'),
      ),
      body: ListView(
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  title: '只有标题',
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('只有标题'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  content: '只有内容',
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('只有内容'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  title: '这是标题',
                  content: '这是内容。',
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('标题和内容'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  content: '这是内容。',
                  actions: [
                    AppDialogAction.cancel(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, true);
                      },
                    ),
                  ],
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('内容和按钮'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  title: '这是标题',
                  content: '这是内容。该属性中{被大括号包围的内容支持高亮。}'
                          '高亮的样式通过{contentHighlightStyle}属性设置。' +
                      '这里的内容可以使用{contentWidgets}属性进行自定义。' +
                      '下面是操作，多个会平分横向空间。',
                  actions: [
                    AppDialogAction.cancel(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, true);
                      },
                    ),
                  ],
                  footer: const Text('这是footer'),
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('啥啥都有'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  title: '自定义的组件都需要自己实现',
                  contentWidgets: [
                    IconFont(IconNames.icon_alipay),
                  ],
                  actions: [
                    AppDialogAction.cancel(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, true);
                      },
                    ),
                  ],
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('自定义Content'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  title: '最复杂的用法',
                  content: '基础功能上添加了动态调节{按钮禁用状态}、以及 {按钮文案}',
                  barrierDismissible: false,
                  actions: [
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, true);
                      },
                      dynamicTitle: _actionTitleSubject,
                      enabled: _enabledSubject,
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        _enabledSubject.add(!_enabledSubject.value);
                        _actionTitleSubject
                            .add('确认' + _enabledSubject.value.toString());
                      },
                      title: '切换状态',
                    ),
                  ],
                ).present(context).then((v) => Flog('你点击了$v'));
              },
              child: const Text('最复杂的用法'),
            ),
          )
        ],
      ),
    );
  }

  _doSomeAsyncTask() {}
}
