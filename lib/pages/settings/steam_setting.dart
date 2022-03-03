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
  SteamSettingPage({Key? key, this.params}) : super(key: key);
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
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("Steam设置"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: FutureBuilder(
        future: getSteamSummary(),
        builder: (BuildContext context, AsyncSnapshot<SteamSummary?> snapshot) {
          return buildBody(context, snapshot.data, model);
        },
      ),
    );
  }

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }

  Widget buildBody(
      BuildContext context, SteamSummary? summery, UserModel user) {
    return SafeArea(
      child: Column(
        children: [
          /// 提示信息
          Container(
            alignment: Alignment.center,
            color: Colors.black,
            height: 30,
            child: Text(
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
              padding: EdgeInsets.symmetric(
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
                      border: Border.all(color: Color(0x7FFFFFFF), width: 3),
                      borderRadius: BorderRadius.all(Radius.circular(3)),
                    ),
                    child: new ClipRRect(
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: avatar_url(summery?.avatarfull ?? ''),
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

                  SizedBox(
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
                                summery?.personaname ?? '昵称',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ),
                            Container(
                              child: Text(
                                "(steam注册时间：" +
                                    (summery != null
                                        ? DateTime.fromMillisecondsSinceEpoch(
                                                summery.timecreated! * 1000)
                                            .toLocal()
                                            .formattedByYYYYMMDD
                                        : '---') +
                                    ")",
                                style:
                                    TextStyle(color: Colors.white, fontSize: 9),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                                child: Text(
                              "steam id：" + (summery?.steamid ?? '--'),
                              style:
                                  TextStyle(color: Colors.white, fontSize: 9),
                            ))
                          ],
                        ),
                        Row(
                          children: [
                            SteamTradeState(type: SteamTradeStateType.error),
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
          Container(
            height: 500.h,
            child: MyWrap.mySettingsList(
              [
                SettingsTile(
                  leading: IconFont(IconNames.icon_open_1),
                  trailing: summery?.communityvisibilitystate == 3
                      ? _buildStateWidget('已公开')
                      : _buildStateWidget('未公开'),
                  title: '公开Steam库存',
                  titleTextStyle:
                      TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  iosChevron: null,
                  onPressed: (context) {},
                ),
                SettingsTile(
                  leading: IconFont(IconNames.icon_link),
                  trailing: _buildStateWidget('已设置'),
                  title: '设置steam交易链接',
                  titleTextStyle:
                      TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  iosChevron: null,
                  onPressed: (context) {
                    NavigatorUtils.pushRoute(context,
                        TradeURLPageRoute(url: user.user!.steamTradeUrl));
                  },
                ),
                SettingsTile(
                  leading: IconFont(IconNames.icon_apikey),
                  trailing: _buildStateWidget('已获取'),
                  title: '设置API key',
                  titleTextStyle:
                      TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  iosChevron: null,
                  onPressed: (context) {
                    NavigatorUtils.pushRoute(context,
                        ApiKeyPageRoute(apiKey: user.user!.steamApiKey));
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
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: Colours.ADColor('#F2F4F4'),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colours.ADColor('#181723'),
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
