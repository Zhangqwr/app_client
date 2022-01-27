import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:flutter/material.dart';

class AppDialogAction extends StatefulWidget {
  final String title;
  final Color titleColor;
  final Color backgroundColor;
  final VoidCallback? onTap;
  const AppDialogAction({
    Key? key,
    required this.title,
    required this.titleColor,
    required this.backgroundColor,
    this.onTap,
  }) : super(key: key);

  /// 创建黄色底的"确认"样式
  AppDialogAction.confirm({this.title = "确认", this.onTap})
      : titleColor = Color(0xFF181723),
        backgroundColor = Color(0xFFFEC030);

  /// 创建灰色底的"取消"样式
  AppDialogAction.cancel({this.title = '取消', this.onTap})
      : titleColor = Color(0xFF64696E),
        backgroundColor = Color(0xFFF1F2F2);

  @override
  _AppDialogActionState createState() => _AppDialogActionState();
}

class _AppDialogActionState extends State<AppDialogAction> {
  @override
  Widget build(BuildContext context) {
    return Ink(
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.all(
          Radius.circular(4),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.all(
          Radius.circular(4),
        ),
        splashColor: widget.backgroundColor,
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              widget.title,
              style: TextStyle(
                color: widget.titleColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        onTap: widget.onTap,
      ),
    );
  }
}

/// 自定义的全屏Dialog
class AppDialog<T> {
  /// 完全自定义的标题组件
  final Widget? title;

  /// 使用默认样式的标题文字
  final String? titleText;

  /// 完全自定义的内容。这些内容会放在Column容器中
  final List<Widget>? content;

  /// 使用默认样式的内容。{highlight} 会被高亮显示。
  final String? message;

  /// [message]中被高亮文字的样式
  final TextStyle? messageHighlightStyle;

  /// 动作按钮
  final List<Widget> actions;

  /// 完全自定义的动作按钮
  final Widget? actionWidget;

  /// 处于动作按钮底部的自定义组件。默认为空。
  final Widget? footer;

  /// 构造器负责收集参数
  AppDialog(
      {this.title,
      this.titleText,
      this.content,
      this.message,
      this.actions = const [],
      this.messageHighlightStyle,
      this.actionWidget,
      this.footer});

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
      children.add(SizedBox(height: 24));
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
    if (title != null) {
      return title;
    }
    if (titleText != null) {
      return Center(
        child: Text(
          titleText ?? '',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      );
    }
    return null;
  }

  /// 构建内容组件
  Widget? _buildContentWidget() {
    if (content != null) {
      return Column(
        children: content ?? [],
      );
    }
    if (message != null) {
      return RichText(
        text: TextSpan(
          children: (message ?? '')
              .splitMap<InlineSpan>(
                RegExp(r'\{.+?\}'),
                onMatch: (m) => TextSpan(
                  text: m.replaceAll(RegExp(r'[{}]'), ''),
                  style: messageHighlightStyle ??
                      TextStyle(color: Color(0xFFFFBB34), fontSize: 12),
                ),
                onNonMatch: (n) => TextSpan(
                  text: n,
                  style: TextStyle(color: Color(0xff333333), fontSize: 12),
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
        children.add(SizedBox(width: 12));
      }
    }
    return children.isNotEmpty ? Row(children: children) : null;
  }
}

class AppDialogDemoPage extends StatelessWidget {
  const AppDialogDemoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('全屏弹窗'),
      ),
      body: ListView(
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  titleText: '只有标题',
                ).present(context).then((v) => print('你点击了$v'));
              },
              child: Text('只有标题'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  message: '只有内容',
                ).present(context).then((v) => print('你点击了$v'));
              },
              child: Text('只有内容'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  titleText: '这是标题',
                  message: '这是内容。',
                ).present(context).then((v) => print('你点击了$v'));
              },
              child: Text('标题和内容'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  message: '这是内容。',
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
                ).present(context).then((v) => print('你点击了$v'));
              },
              child: Text('内容和按钮'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  titleText: '这是标题',
                  message: '这是内容。该属性中{被大括号包围的内容支持高亮。}' +
                      '高亮的样式通过{messageHighlightStyle}属性设置。' +
                      '若你不想显示message，使用{content}属性进行自定义。' +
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
                  footer: Text('这是footer'),
                ).present(context).then((v) => print('你点击了$v'));
              },
              child: Text('啥啥都有'),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                AppDialog(
                  titleText: '自定义的组件都需要自己实现',
                  content: [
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
                ).present(context).then((v) => print('你点击了$v'));
              },
              child: Text('自定义Content'),
            ),
          )
        ],
      ),
    );
  }
}
