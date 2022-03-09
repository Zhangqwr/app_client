import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../models/view_model/user_model.dart';

class TradeURLPage extends StatefulWidget {
  TradeURLPage(@QueryParam("url") this.url, {Key? key, this.params})
      : super(key: key);
  final params;
  String? url;

  @override
  _TradeURLPageState createState() => _TradeURLPageState();
}

Future<String> modifyTradeUrl(String? url) async {
  final api = getOpenapi().getAccountApi();
  try {
    Response<PackBool> resp = await api.modifyTradeUrl(
      updateTradeURL: UpdateTradeURL((b) => b..tradeUrl = url),
    );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return "";
    }
    if (resp.statusCode == 200 && resp.data!.code != 0) {
      return resp.data!.msg!;
    }
  } catch (e) {
    Flog(e);
  }
  return "修改交易链接失败";
}

class _TradeURLPageState extends State<TradeURLPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    logger.i("初始链接：${widget.url}");
    UserModel _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text("设置交易链接"),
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
                      controller: TextEditingController(text: widget.url),
                      onChanged: (String text) => widget.url = text,
                      decoration: const InputDecoration(hintText: '交易链接')),
                ),
                MaterialButton(
                  onPressed: () {
                    String title = Uri.encodeComponent("STEAM");
                    String url2 = 'https://steamcommunity.com/profiles/' +
                        _userModel.user!.steamId +
                        '/tradeoffers/privacy';
                    String url3 = Uri.encodeComponent(url2);
                    NavigatorUtils.push(context,
                        WebViewPageRoute(title: title, url: url3, token: null,initialCookies: SteamUtils.getSteamCookies()));
                  },
                  child: const Text("自动获取"),
                ),
              ],
            ),
            MaterialButton(
              minWidth: double.infinity,
              onPressed: () async {
                var ret = await modifyTradeUrl(widget.url);
                if (ret.isEmpty) {
                  toastInfo("修改交易链接成功");
                  Navigator.pop(context);
                } else {
                  toastInfo(ret);
                }
              },
              child: const Text("保存"),
            ),
          ],
        ),
      ),
    );
  }
}
