import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/AppMain/account/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class AccountSettingPage extends StatefulWidget {
  AccountSettingPage({Key? key}) : super(key: key);

  @override
  _AccountSettingPageState createState() => _AccountSettingPageState();
}

class _AccountSettingPageState extends State<AccountSettingPage> {

  double avatarSize = 80;
  Color textColor = Color(0xff666666);

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return MyWrap.myScaffold(
      "账号设置",
      context,
      Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          textDirection: TextDirection.ltr,
          verticalDirection: VerticalDirection.down,
          children: <Widget>[
            Divider(height: 1, color: AppColors.settingDivider),
            Expanded(child: ListView(children: <Widget>[
              Container(
                margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                child: Row(
                  children: [
                    Text('头像', style: TextStyle(color: Colours.loginTextableColor,fontSize: 17,fontWeight: FontWeight.w500)),
                    Expanded(child: SizedBox()),
                    Container(
                      margin: EdgeInsets.only(right: 5),
                      width: avatarSize,
                      height: avatarSize,
                      color: Colors.transparent,
                      child: new ClipRRect(
                        borderRadius: BorderRadius.circular(40), //圆角度数
                        child: Container(
                          width: avatarSize,
                          height: avatarSize,
                          child: MaterialButton(
                            color: Colors.transparent,
                            onPressed: () {
                            },
                          ),
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        color: AppColors.settingTitle,size: 15)
                  ],
                ),
              ),
              dividerWidget(),
              itemWidget('昵称',_userModel.showName,true),
              dividerWidget(),
              itemWidget('手机账号',_userModel.phoneNumber,false),
              dividerWidget(),
              itemWidget('密码修改','',true),
              dividerWidget(),
              itemWidget('实名认证',_userModel.user?.verifyState != 1?'未认证':_userModel.showIdCard,_userModel.user?.verifyState != 1?true:false),
            ]))
          ]),
    );
  }

  Widget itemWidget(String titleText,String rightTitle,bool isShowArrow) {
    Widget widget = Container(
      margin: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
      child: GestureDetector(
        onTap: () {
          if(!isShowArrow){
            return;
          }
          switch(titleText){
            case '昵称':
              break;
            case '密码修改':
              break;
            case '实名认证':
              NavigatorUtils.push(context, IdentificationPageRoute(params: false));
              break;
          }
        },
        child: Row(
          children: [
            Text(titleText, style: TextStyle(color: Colours.loginTextableColor,fontSize: 17,fontWeight: FontWeight.w500)),
            Expanded(child: SizedBox()),
            Visibility(
              visible: rightTitle.isNotEmpty,
              maintainState: false,
              child: Container(
                margin: EdgeInsets.only(right: 5),
                child: Text(rightTitle,style: TextStyle(color: textColor),),
              ),
            ),
            Visibility(
                visible: isShowArrow,
                maintainState: false,
                child: Icon(Icons.arrow_forward_ios, color: AppColors.settingTitle,size: 15)
            )
          ],
        ),
      ),
    );
    return widget;
  }

  Widget dividerWidget() {
    Widget widget = Divider(height: 1, color: AppColors.settingDivider);
    return widget;
  }
}
