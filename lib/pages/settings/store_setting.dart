import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:settings_ui/settings_ui.dart';


Future<Seller?> getSellerInfo() async {
  final api = getOpenapi().getMeApi();
  Response<PackSeller> resp = await api.mySeller();
  if (resp.statusCode ==200 && resp.data!.code == 0){
    return resp.data!.data!;
  }
  return null;
}

class StoreSettingPage extends StatefulWidget {
  StoreSettingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _StoreSettingPageState createState() => _StoreSettingPageState();
}

class _StoreSettingPageState extends State<StoreSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  bool storeOpened = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("店铺设置"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: MyWrap.mySettingsList(
        [
          SettingsTile(
            trailing: Switch(
              value: storeOpened,
              activeColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  storeOpened = value;
                });
              },
            ),
            title: '店铺状态（'+(storeOpened?'在线':'离线')+'）',
            iosChevron:null,
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamcommunity.com/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.push(
                  context, WebViewPageRoute(title: title, url: url));
            },
          )
        ],
      ),
    );
  }

}
