import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/routes/routers.gr.dart';
import 'package:app_client/widgets/input.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class TradeURLPage extends StatefulWidget {
  TradeURLPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _TradeURLPageState createState() => _TradeURLPageState();
}

class _TradeURLPageState extends State<TradeURLPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    var _phone = "";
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
          children:[
            Flex(
                direction: Axis.horizontal,
                children:[
                  Container(
                    width:300,
                    child:TextField(
                        onChanged: (String text) => _phone = text,
                        decoration: const InputDecoration(
                            hintText: '交易链接')
                    ),
                  ),

                  MaterialButton(
                    onPressed: () {
                        String title = Uri.encodeComponent("STEAM");
                        String url =
                        Uri.encodeComponent('https://steamproxy.net/profiles/76561198962707321/tradeoffers/privacy');
                        NavigatorUtils.push(
                            context, WebViewPageRoute(title: title, url: url));
                    },
                    child:Text("自动获取"),
                  ),
                ],
              ),
            MaterialButton(
              minWidth:double.infinity,
              onPressed: () {  },
              child: Text("保存"),
            ),
          ],
        ),
      ),
    );
  }

}
