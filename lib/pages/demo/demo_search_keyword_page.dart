import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

class DemoSearchKeyWordPage extends StatefulWidget {
  const DemoSearchKeyWordPage({Key? key}) : super(key: key);

  @override
  _DemoSearchKeyWordPageState createState() => _DemoSearchKeyWordPageState();
}

class _DemoSearchKeyWordPageState extends State<DemoSearchKeyWordPage> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    Log.d('初始化首页');
    _setTextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text("搜索框"),
      ),
      body: Container(
        color: const Color(0xFF0091EA),
        child: ListView(
          children: [
            SearchWidget(
                controller: _controller,
                onEditingClick: (value) {
                  NavigatorUtils.push(
                          context, SearchIndexPageRoute(getKeyWorkResult: true))
                      .then((value) {
                    _controller.text = value as String;
                  });
                }),
            const Text("搜索框组件，\n点击进入搜索输入页面，\n输入完成会回传关键字，\n收到关键字处理相关逻辑")
          ],
        ),
      ),
    );
  }

  _setTextEditingController() {
    String textValue = "";
    _controller = TextEditingController.fromValue(TextEditingValue(
        // 设置内容
        text: textValue,
        // 保持光标在最后
        selection: TextSelection.fromPosition(TextPosition(
            affinity: TextAffinity.downstream, offset: textValue.length))));
  }
}
