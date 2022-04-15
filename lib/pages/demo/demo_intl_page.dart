import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DemoIntlPage extends StatefulWidget {
  const DemoIntlPage({Key? key}) : super(key: key);

  @override
  _DemoIntlPageState createState() => _DemoIntlPageState();
}

class _DemoIntlPageState extends State<DemoIntlPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CurrentLocale>(
      builder: (context, currentLocale, child) {
        return Scaffold(
          appBar: AppBar(
            leading: const CustomBackButton(),
            title: const Text('应用国际化'),
          ),
          body: CustomScrollView(
            slivers: [
              _buildItem(const Text('范例1：单独使用对应文字'), () {}),
              _buildItem(Text(S.of(context).appName), () {}),
              _buildItem(const Text('范例2：传递一个字符串'), () {}),
              _buildItem(
                  Text(S.of(context).currentLanguage(Intl.getCurrentLocale())),
                  () {}),
              _buildItem(
                  Text(S
                      .of(context)
                      .currentLanguage(currentLocale.value.languageCode)),
                  () {}),
              _buildItem(const Text('范例3：传递多个字符串'), () {}),
              _buildItem(
                  Text(S.of(context).testTwoParameters('第一个', '第二个')), () {}),
              _buildItem(const Text('范例4：切换语言'), () {}),
              _buildItem(const Text('中文：点击切换'), () {
                currentLocale.setLocalByCode('zh', null); // 暂时不指定国家代码
                // currentLocale.setLocalByCode('zh', 'CN');
              }),
              _buildItem(const Text('英语：点击切换'), () {
                currentLocale.setLocalByCode('en', null);
                // currentLocale.setLocalByCode('en', 'US');
              }),
              _buildItem(const Text('泰语：点击切换'), () {
                currentLocale.setLocalByCode('th', null);
                // currentLocale.setLocalByCode('th', 'TH');
              }),
            ],
          ),
        );
      },
    );
  }

  SliverToBoxAdapter _buildItem(Widget child, GestureTapCallback? onTap) {
    return SliverToBoxAdapter(
      child: InkWell(
        onTap: onTap,
        child: Container(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }
}
