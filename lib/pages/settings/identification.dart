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
        Navigator.of(context).pop("refresh");
      }else{
        return toastInfo(rs.data!.msg!);
      }
    } catch (e) {
      logger.e("api identification: error ", e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("实名认证"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
        child:Column(
          children:[
          Flex(
            direction: Axis.horizontal,
            children:[
              Flexible(
                child:Container(
                  alignment: Alignment.center,
                  color:Colors.black,
                  height:50,
                  child:Text(
                    "实名信息将影响您的网站使用和提现，请填写真实信息",
                    style:TextStyle(
                      color: Colors.white,

                    ),
                    textAlign:TextAlign.center,
                  )
                )
              )
            ],
          ),

          Flex(
            direction: Axis.horizontal,
            children:[
              Container(
                margin: EdgeInsets.only(left:30.w, top: 20.h),
                child:Text("真实姓名")
              ),
              Expanded(
                child:CustomInput(
                  keyboardType: TextInputType.text,
                  margin: EdgeInsets.only(left:30.w, top: 20.h),
                  controller: _nameController,
                  autofocus: true,
                  textColor: Colors.black,
                  hintText: '请输入真实姓名',
                  hintColor: AppColors.loginText,
                  inputType: INPUT_TYPE.normal,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(20)
                  ],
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
              ),
            ],
          ),
          Flex(
            direction: Axis.horizontal,
            children:[
              Container(
                  margin: EdgeInsets.only(left:30.w, top: 50.h),
                  child:Text("身份证号")
              ),
              Expanded(
                child:CustomInput(
                  keyboardType: TextInputType.text,
                  margin: EdgeInsets.only(left: 30.w, top: 50.h),
                  controller: _idCardController,
                  autofocus: true,
                  textColor: Colors.black,
                  hintText: '请输身份证号',
                  hintColor: AppColors.loginText,
                  inputType: INPUT_TYPE.normal,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(18)
                  ],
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
              ),
            ],
          ),
            Container(
                margin: EdgeInsets.only(top: 50),
              child:BasicBtn(
                  title: '实名认证',
                  color: isProcessing
                      ? AppColors.disabledBtn
                      : AppColors.primaryBtn, // 背景
                  onPressed: identify
              )
            )]
      ),
      )
    );
  }

}
