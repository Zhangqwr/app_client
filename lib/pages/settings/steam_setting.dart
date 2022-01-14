import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:settings_ui/settings_ui.dart';


class SteamSettingPage extends StatefulWidget {
  SteamSettingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SteamSettingPageState createState() => _SteamSettingPageState();
}

class _SteamSettingPageState extends State<SteamSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("Steam设置"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: MyWrap.mySettingsList(
        [
          SettingsTile(
            leading: const Icon(Icons.add),
            title: '公开Steam库存',
            subtitle: "已经公开",
            iosChevron:null,
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamcommunity.com/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.push(
                  context, WebViewPageRoute(title: title, url: url));
            },
          ),
          SettingsTile(
            leading: const Icon(Icons.remove),
            title: '设置steam交易链接',
            subtitle: "已经设置",
            trailing:null,
            iosChevron:null,
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamproxy.net/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.pushNamed(context, RouteName.steamTradeURL);
            },
          ),
          SettingsTile(
            leading: const Icon(Icons.remove),
            title: '设置API key',
            subtitle: "已获取",
            trailing:null,
            iosChevron:null,
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamproxy.net/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.pushNamed(context, RouteName.steamAPIKey);
            },
          ),
        ],
      ),
    );
  }

}
