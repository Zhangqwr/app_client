import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/components/CustomInput/CustomInput.dart';
import 'package:cs2go_app/pages/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class IdentificationPage extends StatefulWidget {
  IdentificationPage({Key? key, this.params}) : super(key: key);
  //是否登录后的认证
  final params;

  @override
  _IdentificationPageState createState() => _IdentificationPageState();
}

class _IdentificationPageState extends State<IdentificationPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  bool legalRealName = false; // 姓名合法
  bool legalIdCard = false; // 身份证号合法
  final _nameController = TextEditingController();
  final _idCardController = TextEditingController();
  bool isProcessing = false; // 处理中

  // 实名认证按钮
  identify() async {
    if (!legalRealName) return toastInfo('姓名不符合规范，请检查');
    if (!legalIdCard) return toastInfo('身份证号不符合规范，请检查');
    String realName = _nameController.text;
    String idCard = _idCardController.text;
    if (realName.isEmpty) {
      return toastInfo('请输入正确的姓名');
    }
    if (idCard.isEmpty) {
      return toastInfo('请输入正确的身份证号');
    }
    try {
      final instance = getOpenapi().getLoginApi();
      var rs = await instance.identification(
        identificationRequest: IdentificationRequest((b) => b
          ..realName = realName
          ..idCard = idCard),
      );
      var _userModel = Provider.of<UserModel>(context, listen: false);
      if (rs.data!.code == 0) {
        toastInfo('认证成功');
        if(widget.params){
          //登录认证后回到首页
          context.router.popUntilRoot();
        }else{
          Navigator.of(context).pop("refresh");
        }
      } else {
        return toastInfo(rs.data!.msg!);
      }
    } catch (e) {
      logger.e("api identification: error ", e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.barBackground,
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: AppColors.barBackground,
          elevation: 0.0, //去掉阴影效果
          actions: [
            Visibility(
              visible: widget.params,
              child: Container(
                  alignment:Alignment.center,
                  margin: EdgeInsets.only(right: 40.w),
                  child: GestureDetector(
                  onTap: () {
                    context.router.popUntilRoot();
                 },
                   child: Text('跳过',
                       style: TextStyle(color: Color(0xffFFBB34), fontSize: 15)),
              )),
            )
          ],
        ),
        body: SafeArea(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 36.w),
            child: Column(children: [
              // Flex(
              //   direction: Axis.horizontal,
              //   children:[
              //     Flexible(
              //       child:Container(
              //         alignment: Alignment.center,
              //         color:Colors.black,
              //         height:50,
              //         child:Text(
              //           "实名信息将影响您的网站使用和提现，请填写真实信息",
              //           style:TextStyle(
              //             color: Colors.white,
              //
              //           ),
              //           textAlign:TextAlign.center,
              //         )
              //       )
              //     )
              //   ],
              // ),

              titleText(),
              CustomInput(
                keyboardType: TextInputType.text,
                margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                controller: _nameController,
                autofocus: true,
                textColor: Colours.loginInputColor,
                hintText: '请输入姓名',
                hintColor: AppColors.loginText,
                inputFormatters: [LengthLimitingTextInputFormatter(20)],
                inputType: INPUT_TYPE.normal,
                onChanged: (String val) {
                  if (val.isEmpty || val.length > 20) {
                    setState(() {
                      legalRealName = false;
                    });
                  } else {
                    setState(() {
                      legalRealName = true;
                    });
                  }
                },
              ),

              CustomInput(
                keyboardType: TextInputType.text,
                controller: _idCardController,
                autofocus: true,
                textColor: Colours.loginInputColor,
                hintText: '请输入身份证号',
                hintColor: AppColors.loginText,
                inputFormatters: [LengthLimitingTextInputFormatter(18)],
                inputType: INPUT_TYPE.normal,
                onChanged: (String val) {
                  if (ValidateUtils.isLegalIdCard(val)) {
                    setState(() {
                      legalIdCard = true;
                    });
                  } else {
                    setState(() {
                      legalIdCard = false;
                    });
                  }
                },
              ),
              Container(
                margin: EdgeInsets.only(
                  top: 64.w,
                  bottom: 46.w,
                  left: 48.w,
                  right: 48.w,
                ),
                child: BasicBtn(
                  title: '完成认证',
                  titleColor: legalRealName && legalIdCard
                      ? Colours.loginTextableColor
                      : Colours.loginTextDisableColor,
                  color: legalIdCard && legalIdCard
                      ? Colours.inputIconColor
                      : Colours.loginBtnDisableColor, // 背景
                  onPressed: identify,
                ),
              ),

              // Flex(
              //   direction: Axis.horizontal,
              //   children:[
              //     Container(
              //       margin: EdgeInsets.only(left:30.w, top: 20.h),
              //       child:Text("真实姓名")
              //     ),
              //     Expanded(
              //       child:CustomInput(
              //         keyboardType: TextInputType.text,
              //         margin: EdgeInsets.only(left:30.w, top: 20.h),
              //         controller: _nameController,
              //         autofocus: true,
              //         textColor: Colors.black,
              //         hintText: '请输入真实姓名',
              //         hintColor: AppColors.loginText,
              //         inputType: INPUT_TYPE.normal,
              //         inputFormatters: [
              //           LengthLimitingTextInputFormatter(20)
              //         ],
              //         onChanged: (String val) {
              //           if (val.isEmpty || val.length > 20) {
              //             setState(() {
              //               legalRealName = false;
              //             });
              //           } else {
              //             setState(() {
              //               legalRealName = true;
              //             });
              //           }
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              // Flex(
              //   direction: Axis.horizontal,
              //   children:[
              //     Container(
              //         margin: EdgeInsets.only(left:30.w, top: 50.h),
              //         child:Text("身份证号")
              //     ),
              //     Expanded(
              //       child:CustomInput(
              //         keyboardType: TextInputType.text,
              //         margin: EdgeInsets.only(left: 30.w, top: 50.h),
              //         controller: _idCardController,
              //         autofocus: true,
              //         textColor: Colors.black,
              //         hintText: '请输身份证号',
              //         hintColor: AppColors.loginText,
              //         inputType: INPUT_TYPE.normal,
              //         inputFormatters: [
              //           LengthLimitingTextInputFormatter(18)
              //         ],
              //         onChanged: (String val) {
              //           if (ValidateUtils.isLegalIdCard(val)) {
              //             setState(() {
              //               legalIdCard = true;
              //             });
              //           } else {
              //             setState(() {
              //               legalIdCard = false;
              //             });
              //           }
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              //   Container(
              //       margin: EdgeInsets.only(top: 50),
              //     child:BasicBtn(
              //         title: '实名认证',
              //         color: isProcessing
              //             ? AppColors.disabledBtn
              //             : AppColors.primaryBtn, // 背景
              //         onPressed: identify
              //     )
              //   ),
            ]),
          ),
        ));
  }

  // 顶部标题
  Widget titleText() {
    Widget titleWidget = Container();
    titleWidget = Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 50.h, left: 48.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.params ? '注册成功 - 完善实名认证' : '完善实名认证',
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: Color(0xFF1C1C1C),
                    fontSize: 21,
                    fontWeight: FontWeight.bold)),
            Container(
                margin: EdgeInsets.only(top: 7.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('实名信息将影响您的',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Colours.profileText,
                          fontSize: 11,
                        )),
                    Text(' 网站使用 ',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: AppColors.settingTitle,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        )),
                    Text('和',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Colours.profileText,
                          fontSize: 11,
                        )),
                    Text(' 提现',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: AppColors.settingTitle,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        )),
                    Text(',请填写真实信息!',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Colours.profileText,
                          fontSize: 11,
                        )),
                  ],
                )),
          ],
        ));
    return titleWidget;
  }
}
