import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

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
}
