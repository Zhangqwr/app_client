import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/settings/widgets/steam_trade_state.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class SteamSettingPage extends StatefulWidget {
  const SteamSettingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SteamSettingPageState createState() => _SteamSettingPageState();
}

Future<SteamSummary?> getSteamSummary() async {
  final api = getOpenapi().getSteamInventoryApi();
  try {
    Response<PackSteamSummary> resp = await api.getSteamSummary();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!;
    }
    if (resp.statusCode == 200 && resp.data!.code != 0) {
      toastInfo(resp.data!.msg!);
    }
  } catch (e) {
    toastInfo(e.toString());
  }

  return null;
}

class _SteamSettingPageState extends State<SteamSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    isVisible = model.user!.steamInventoryVisibility == 3;

    return Scaffold(
        backgroundColor: AppColors.appBackground,
        key: scaffoldKey,
        appBar: AppBar(
          title: const Text("Steam设置"),
          centerTitle: true,
          backgroundColor: AppColors.appBackground,
        ),
        body: buildBody(context, model)
        // FutureBuilder(
        //   future: getSteamSummary(),
        //   builder: (BuildContext context, AsyncSnapshot<SteamSummary?> snapshot) {
        //     return buildBody(context, snapshot.data, model);
        //   },
        // ),
        );
  }

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }

  void refreshVisibility(String data) {
    if (data == "3") {
      setState(() {
        isVisible = true;
      });
    } else if (data == "1") {
      setState(() {
        isVisible = false;
      });
    } else if (data == "2") {
      setState(() {
        isVisible = false;
      });
    }
  }

  Widget buildBody(BuildContext context, UserModel user) {
    return SafeArea(
      child: Column(
        children: [
          /// 提示信息
          Container(
            alignment: Alignment.center,
            color: Colors.black,
            height: 30,
            child: const Text(
              "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          /// 基本信息
          Container(
            color: AppColors.settingCardBackground,
            height: 90,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Dimens.gap_dp15,
                vertical: Dimens.gap_dp10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  /// 头像
                  Container(
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: const Color(0x7FFFFFFF), width: 3),
                      borderRadius: const BorderRadius.all(Radius.circular(3)),
                    ),
                    child: ClipRRect(
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: avatar_url(user.avatar),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: MaterialButton(
                          color: Colors.transparent,
                          onPressed: () {
                            NavigatorUtils.pushNamed(
                                context, RouteName.mySettings);
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: Dimens.gap_dp8,
                  ),

                  /// 详细信息
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Container(
                              child: Text(
                                user.showName,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ),
                            Container(
                              child: Text(
                                "(steam注册时间：" +
                                    (user.user?.steamCreateTime != null
                                        ? user.user!.steamCreateTime!
                                            .toLocal()
                                            .formattedByYYYYMMDD
                                        : '---') +
                                    ")",
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 9),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                                child: Text(
                              "steam id：" + (user.user?.steamId ?? '--'),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 9),
                            ))
                          ],
                        ),
                        Row(
                          children: [
                            isVisible &&
                                    user.user?.steamApiKey != null &&
                                    user.user?.steamTradeUrl != null
                                ? const SteamTradeState(
                                    type: SteamTradeStateType.normal)
                                : const SteamTradeState(
                                    type: SteamTradeStateType.error),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// 设置列表
          SizedBox(
            height: 500.h,
            child: MyWrap.mySettingsList(
              [
                SettingsTile(
                  leading: IconFont(IconNames.icon_open_1),
                  trailing: isVisible
                      ? _buildStateWidget('已公开')
                      : _buildStateWidget('未公开'),
                  title: '公开Steam库存',
                  titleTextStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                  iosChevron: null,
                  onPressed: (context) {
                    String title = Uri.encodeComponent("STEAM");
                    String url = 'https://steamcommunity.com/profiles/' +
                        user.user!.steamId +
                        '/edit/settings';
                    String url2 = Uri.encodeComponent(url);
                    NavigatorUtils.push(
                            context,
                            WebViewPageRoute(
                                title: title, url: url2, token: null))
                        .then((data) => {refreshVisibility(data.toString())});
                  },
                ),
                SettingsTile(
                  leading: IconFont(IconNames.icon_link),
                  trailing: user.user!.steamTradeUrl != null &&
                          user.user!.steamTradeUrl != ""
                      ? _buildStateWidget('已设置')
                      : _buildStateWidget('未设置'),
                  title: '设置steam交易链接',
                  titleTextStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                  iosChevron: null,
                  onPressed: (context) {
                    String title = Uri.encodeComponent("STEAM");
                    String url2 = 'https://steamcommunity.com/profiles/' +
                        user.user!.steamId +
                        '/tradeoffers/privacy';
                    String url3 = Uri.encodeComponent(url2);
                    NavigatorUtils.push(
                            context,
                            WebViewPageRoute(
                                title: title, url: url3, token: null))
                        .then((data) => {
                              if (data == 'refresh') {user.refreshUserInfo()}
                            });
                  },
                ),
                SettingsTile(
                  leading: IconFont(IconNames.icon_apikey),
                  trailing: user.user!.steamApiKey != null &&
                          user.user!.steamApiKey != ""
                      ? _buildStateWidget('已获取')
                      : _buildStateWidget('未获取'),
                  title: '设置API key',
                  titleTextStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                  iosChevron: null,
                  onPressed: (context) {
                    String title = Uri.encodeComponent("STEAM");
                    String url = Uri.encodeComponent(
                        'https://steamcommunity.com/dev/apikey');
                    NavigatorUtils.push(
                            context,
                            WebViewPageRoute(
                                title: title, url: url, token: null))
                        .then((data) => {
                              if (data == 'refresh') {user.refreshUserInfo()}
                            });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStateWidget(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.fromHex('#F2F4F4'),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.fromHex('#181723'),
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
