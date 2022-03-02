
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
  final double baseTextSize = 32.sp; // 输入框文字
  final double _slaSize = 26.sp; // 协议文字大小
  Color desTextColor = Color(0xFFB4B9C6);
  final _phoneController = TextEditingController(text: '');
  Color tipsColor = Color(0xff1C1C1C);
  bool isSelected = false;
  bool legalInput = false; // 输入是否合法
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  String savedPhoneNumber =
      SpUtil.getString(Constant.phone)!; //通过手机号判断是验证码登录还是密码登录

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
      logger.e("apiOnSteamactivate: error ", e);
    }

  }

  @override
  void dispose() {
    super.dispose();
  }
  // 头像组件高度
  double avatarHeight = 100;

  Widget _buildSliverAppBar(BuildContext context) {
    UserModel _userModel = Provider.of<UserModel>(context);
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + MediaQuery.of(context).padding.top;

    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top,
      leading: IconButton(
        icon: Icon(Icons.clear, color: Colors.black),
        onPressed: () => Navigator.of(context).pop(),
      ),
      elevation: 5,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: [StretchMode.zoomBackground],
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.loginBg,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                color: Colors.transparent,
                height: navHeight,
              ),
              Container(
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
                margin:EdgeInsets.only(top:(MediaQuery.of(context).size.height-navHeight)/10),
                width:MediaQuery.of(context).size.width/2,
                child:Text(widget.accountInfo!.data!.steamName??""),
              ),
              Container(
                margin:EdgeInsets.only(top:20),
                width:MediaQuery.of(context).size.width/2,
                child:Text("注册时间："+(widget.accountInfo!.data!.steamCreateTime.toString())),
              ),
              SafeArea(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 36.w),
                  child: Column(
                    children: [
                      Container(
                        color: Colors.transparent,
                        height: MediaQuery.of(context).size.height/2,
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 50, left: 20, right: 20),
                        child: BasicBtn(
                          title: '确认注册',
                          color: AppColors.primaryBtn,
                          onPressed: () {
                            signup(widget.accountInfo!.data!,_userModel);
                            // NavigatorUtils.push(
                            //     context, WebViewPageRoute(title: title, url: u));
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> components = [];
    savedPhoneNumber =
    SpUtil.getString(Constant.phone)!;


    return
      Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: <Widget>[_buildSliverAppBar(context), ...components],
      ),
    );
  }
}
