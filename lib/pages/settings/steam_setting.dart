import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/pair.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/color_utils.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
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
  Response<PackSteamSummary> resp = await api.getSteamSummary();
  if (resp.statusCode ==200 && resp.data!.code == 0){
    return resp.data!.data!;
  }
  return null;
}

class _SteamSettingPageState extends State<SteamSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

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
          return buildBody(context, snapshot.data,model);
        },
    ),
    );
  }


  Widget buildBody(BuildContext context, SteamSummary? summery,UserModel user) {
    if (summery == null || summery.steamid == null) {
      return Container(
        // margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
        width: double.infinity,
        height:double.infinity,
        decoration: BoxDecoration(
          color: Colours.transaction_bg,
        ),
        child: Text("正在刷新",style:TextStyle(color: Colors.white),textAlign: TextAlign.center),
      );
    }
    return SafeArea(
        child:Column(
            children:
            [
              Container(
                  alignment: Alignment.center,
                  color:Colors.black,
                  height:50,
                  child:Text(
                    "请开启加速器后，进行steam账号的设置，如有问题请前往“帮助中心”“问题反馈”进行反馈",
                    style:TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                    textAlign:TextAlign.center,
                  )
              ),

              Container(
                  color:AppColors.settingCardBackground,
                  height:150,
                  alignment: Alignment.centerLeft,
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                          children:[
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color:Color(0x7FFFFFFF),width: 3),
                                borderRadius: BorderRadius.all(Radius.circular(3)),
                              ),
                              margin: EdgeInsets.only(left:30.w, top: 20.h),
                              child:new ClipRRect(
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: user.showSteamAvatar,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: MaterialButton(
                                    color: Colors.transparent,
                                    onPressed: () {
                                      NavigatorUtils.pushNamed(context, RouteName.mySettings);
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ]
                      ),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:[
                            Row(
                                children:[
                                  Container(
                                    margin: EdgeInsets.only(left:30.w, top: 20.h),
                                    child:Text(summery.personaname,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 20
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(left:20.w, top: 20.h),
                                    child:Text("(steam注册时间："+summery.timecreated.toString()+")",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 11
                                      ),
                                    ),
                                  )
                                ]
                            ),
                            Row(
                              children:[
                                Container(
                                    margin: EdgeInsets.only(left:30.w, top: 20.h),
                                    child:Text("steam id: " + summery.steamid,style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11
                                    ),)
                                )

                              ],
                            ),
                            Row(
                                children:[
                                  Container(
                                    alignment: Alignment.center,
                                    margin: EdgeInsets.only(left:30.w, top: 20.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(5)),
                                      color:Colors.green,
                                    ),
                                    padding: EdgeInsets.all(4),
                                    child:RichText(

                                      text:TextSpan(
                                          children: [
                                            WidgetSpan(
                                                alignment: PlaceholderAlignment.middle,
                                                child: Container(
                                                  margin: EdgeInsets.only(right:10.w),
                                                  child:IconFont(IconNames.icon_normal,size: 14,color:'#fff'),
                                                )
                                            ),
                                            TextSpan(
                                                text: "正常交易"
                                            )
                                          ]
                                      ),
                                    ),
                                  ),
                                  Container(
                                      margin: EdgeInsets.only(left:30.w, top: 20.h),
                                      child:ElevatedButton(
                                        child:Text('解绑'),
                                        style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty.resolveWith((states)
                                          {
                                            return Color(0x14FFFFFF);
                                          }),
                                          foregroundColor: MaterialStateProperty.resolveWith((states)
                                          {
                                            return Colors.white;
                                          }),
                                        ),
                                        onPressed: (){},
                                      )
                                  ),
                                  Container(
                                      margin: EdgeInsets.only(left:30.w, top: 20.h),
                                      child:ElevatedButton(
                                        child:Text('换绑'),
                                        style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty.resolveWith((states)
                                          {
                                            return Color(0x81D8D8D8);
                                          }),
                                          foregroundColor: MaterialStateProperty.resolveWith((states)
                                          {
                                            return Colors.white;
                                          }),
                                        ),
                                        onPressed: (){},
                                      )
                                  ),
                                ]
                            ),
                          ]
                      )

                    ],
                  )

              ),
              Container(
                height:500.h,
                child:MyWrap.mySettingsList(
                  [
                    SettingsTile(
                      leading: IconFont(IconNames.icon_open_1),
                      trailing: summery.communityvisibilitystate == 3 ? Text("已公开") : Text("未公开"),
                      title: '公开Steam库存',
                      iosChevron:null,
                      onPressed: (context) {

                      },
                    ),
                    SettingsTile(
                      leading: IconFont(IconNames.icon_link),
                      trailing:Text("已设置"),
                      title: '设置steam交易链接',
                      subtitle: "已经设置",
                      iosChevron:null,
                      onPressed: (context) {
                      },
                    ),
                    SettingsTile(
                      leading: IconFont(IconNames.icon_apikey),
                      trailing:Text("已获取"),
                      title: '设置API key',
                      subtitle: "已获取",
                      iosChevron:null,
                      onPressed: (context) {
                      },
                    ),
                  ],
                ),
              )


            ]));
  }


}
