import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class TradeURLPage extends StatefulWidget {
  TradeURLPage(@QueryParam("url") this.url, {Key? key, this.params})
      : super(key: key);
  final params;
  String? url;

  @override
  _TradeURLPageState createState() => _TradeURLPageState();
}

class _TradeURLPageState extends State<TradeURLPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  String? urlText;

  @override
  Widget build(BuildContext context) {
    logger.i("初始链接：${this.widget.url}");
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("设置交易链接"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Flex(
              direction: Axis.horizontal,
              children: [
                Expanded(
                  child: TextField(
                      controller: TextEditingController(text: this.widget.url),
                      onChanged: (String text) => this.widget.url = text,
                      decoration: const InputDecoration(hintText: '交易链接')),
                ),
                MaterialButton(
                  onPressed: () {
                    String title = Uri.encodeComponent("STEAM");
                    String url = Uri.encodeComponent(
                        'https://steamproxy.net/profiles/76561198962707321/tradeoffers/privacy');
                    NavigatorUtils.push(
                        context, WebViewPageRoute(title: title, url: url));
                  },
                  child: Text("自动获取"),
                ),
              ],
            ),
            MaterialButton(
              minWidth: double.infinity,
              onPressed: () {},
              child: Text("保存"),
            ),
          ],
        ),
      ),
    );
  }
}
