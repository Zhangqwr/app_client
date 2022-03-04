
import 'package:auto_route/annotations.dart';
import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/steam_info.dart';
import 'package:cs2go_app/pages/Login/tmp_login_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

import '../../widgets/yellowButton.dart';
import 'components/BasicBtn/BasicBtn.dart';
import 'components/CustomCheckbox/CustomCheckbox.dart';
import 'components/CustomInput/CustomInput.dart';
import 'package:cs2go_app/utils/screen.dart';

/// 登陆流程处理回调。若user有值，则代表登陆成功
typedef LoginProgressHandler = void Function({Account? user});

class SignUpPage extends StatefulWidget {
  const SignUpPage(@QueryParam("accountInfo") this.accountInfo,{Key? key, this.params}) : super(key: key);
  final params;
  final PackAccountRegedit? accountInfo;


  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  static Logger logger = Logger();
  Color desTextColor = const Color(0xFFB4B9C6);
  Color tipsColor = const Color(0xff1C1C1C);
  bool isSelected = false;
  bool legalInput = false; // 输入是否合法
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  // 注册按钮
  signup(AccountRegedit account,UserModel _userModel) async {
    try {
      final instance = getOpenapi().getLoginApi();

      var user = await instance.onSteamactivate(
          steamHash:account.steamHash
      );
      if (user.data!.code == 0) {
        _userModel.saveUser(user.data!.data!);
        //注册并成功，打开steam信息设置页
        // context.router.popUntilRoot();
        NavigatorUtils.replaceRoute(context, SteamInfoPageRoute(accountInfo: user.data!.data!));
      } else {
        toastInfo(user.data!.msg.toString());
      }
    } catch (e) {
      logger.e("api OnSteamActivate: error ", e);
    }

  }

  @override
  void dispose() {
    super.dispose();
  }
  // 头像组件高度
  double avatarHeight = 100;

  Widget _buildSliverAppBar(BuildContext context) {

    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + MediaQuery.of(context).padding.top;

    return Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                color: Colors.transparent,
                height: navHeight,
              ),
              SizedBox(
                width: avatarHeight,
                height: avatarHeight,
                child: ClipOval(
                  child: NetImage(
                    fit: BoxFit.cover,
                    placeholder: Assets.images.my.defaultAvatar,
                    url: widget.accountInfo!.data!.steamAvatarUrl,
                  ),
                ),
              ),
              Container(
                margin:EdgeInsets.only(top:30.h),
                child:Text(
                    widget.accountInfo!.data!.steamName??"",
                    style:TextStyle(fontSize:38.sp,fontWeight:FontWeight.bold)
                ),
              ),
              Container(
                margin:const EdgeInsets.only(top:5),
                child:Text("注册时间："+(widget.accountInfo!.data!.steamCreateTime.toString().split(" ")[0]),
                    style:TextStyle(fontSize:28.sp)
                ),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    UserModel _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
      child: Stack(
      children: [
      // 底部背景
      Container(
      decoration: BoxDecoration(
      color: Colors.white,
        image: DecorationImage(
          image: Assets.images.loginBg,
          fit: BoxFit.cover,
        ),
      )),// 功能区
        SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                // 顶部导航
                Container(
                  color: Colors.transparent,
                  height: navBarHeight(context),
                  child: AppBar(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    leading: IconButton(
                      icon: const Icon(Icons.clear, color: Colors.black),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
                SizedBox(
                  height: 168.h,
                ),
                _buildSliverAppBar(context),
                Expanded(child: Container()),
                Container(
                  margin: const EdgeInsets.only(bottom: 50, left: 20, right: 20),
                  child: BasicBtn(
                    title: '确认注册',
                    color: AppColors.primaryBtn,
                    onPressed: () async {
                      signup(widget.accountInfo!.data!,_userModel);
                      // NavigatorUtils.push(
                      //     context, WebViewPageRoute(title: title, url: u));
                    },
                  ),
                ),
                SizedBox(
                  height: 140.h,
                ),
              ],
            ),
          ),
        ),
      ],
      ),
      ),
    );


    // return
    //   Scaffold(
    //   backgroundColor: Colors.white,
    //   body: CustomScrollView(
    //     slivers: <Widget>[_buildSliverAppBar(context), ...components],
    //   ),
    // );
  }
}
