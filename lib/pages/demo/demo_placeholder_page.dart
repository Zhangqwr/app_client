import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

class DemoPlaceholderPage extends StatefulWidget {
  const DemoPlaceholderPage({Key? key}) : super(key: key);

  @override
  _DemoPlaceholderPageState createState() => _DemoPlaceholderPageState();
}

class _DemoPlaceholderPageState extends State<DemoPlaceholderPage> {
  int showIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: const CustomBackButton(),
          title: const Text("占位视图"),
          actions: [
            Center(
              child:
                  SelectableText("切换", textAlign: TextAlign.center, onTap: () {
                setState(() {
                  showIndex++;
                  if (showIndex > 3) {
                    showIndex = 1;
                  }
                });
              }),
            )
          ]),
      body: buildContentWidget(context),
    );
  }

  /// 无数据视图
  Widget buildContentWidget(BuildContext context) {
    if (showIndex == 1) {
      return showPlaceholderLoading(context: context);
    } else if (showIndex == 2) {
      return showPlaceholderEmpty(context: context, showText: '自定义内容');
    } else if (showIndex == 3) {
      return showPlaceholderError(
          context: context,
          showText: '自定义内容',
          onTap: () {
            Log.d(123456);
          });
    } else {
      return Container();
    }
  }
}
