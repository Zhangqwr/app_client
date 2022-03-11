import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';

class ApiKeyPage extends StatefulWidget {
  ApiKeyPage(@QueryParam("api_key") this.apiKey, {Key? key, this.params})
      : super(key: key);
  final params;
  String? apiKey;

  @override
  _ApiKeyPageState createState() => _ApiKeyPageState();
}

Future<bool> modifyApiKey(String? apiKey) async {
  final api = getOpenapi().getAccountApi();
  try {
    Response<PackBool> resp = await api.modifySteamApi(
      updateSteamApiKey: UpdateSteamApiKey((b) => b..apiKey = apiKey),
    );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return true;
    }
  } catch (e) {
    Flog(e);
  }
  return false;
}

class _ApiKeyPageState extends State<ApiKeyPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    var _phone = "";
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text("设置Api Key"),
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
                      controller: TextEditingController(text: widget.apiKey),
                      onChanged: (String text) => widget.apiKey = text,
                      decoration: const InputDecoration(hintText: 'api key')),
                ),
                MaterialButton(
                  onPressed: () {
                    String title = Uri.encodeComponent("STEAM");
                    String url = Uri.encodeComponent(SteamLink.apikey);
                    NavigatorUtils.push(context,
                        WebViewPageRoute(title: title, url: url, token: null,initialCookies: SteamUtils.getSteamCookies())
                    );
                  },
                  child: const Text("自动获取"),
                ),
              ],
            ),
            MaterialButton(
              minWidth: double.infinity,
              onPressed: () async {
                var ret = await modifyApiKey(widget.apiKey);
                if (ret) {
                  toastInfo("修改api key成功");
                  Navigator.pop(context);
                } else {
                  toastInfo("修改api key失败");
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
