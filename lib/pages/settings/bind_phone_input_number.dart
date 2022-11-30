import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/constants/user-preferences-key.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/counter/src/counter.dart';
import 'package:cs2go_app/pages/settings/verification_code_timer_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sp_util/sp_util.dart';

/// 绑定手机号（输入手机号页面）
class BindPhoneInputNumberPage extends StatefulWidget {
  const BindPhoneInputNumberPage({Key? key, required this.enableSkip})
      : super(key: key);

  final bool enableSkip;

  @override
  _BindPhoneInputNumberPageState createState() =>
      _BindPhoneInputNumberPageState();
}

class _BindPhoneInputNumberPageState extends State<BindPhoneInputNumberPage> {
  /// 国家代码(写死泰国)
  final String countryCode = "66";

  String get countryCodeShow => "+" + countryCode;
  var legalInput = false;

  final _editingController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(S.current.bindPhoneNumber),
      ),
      backgroundColor: AppColors.colorFFF,
      body: Container(
        padding: EdgeInsets.only(
            left: Dimens.screenPaddingBig,
            right: Dimens.screenPaddingBig,
            top: Dimens.screenPaddingBig),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              defaultUserModel.user?.phoneNumber == null
                  ? S.current.bindPhoneDescribe
                  : S.current.replaceBindPhoneDescribe,
              style: TextStyle(
                  color: AppColors.color333,
                  fontSize: 34.customFit,
                  fontWeight: fontWeightMedium),
            ),
            Gaps.vGap8,
            Text(
              S.current.bindPhoneDescribeDetailed,
              style: TextStyle(
                color: AppColors.color666,
                fontSize: 24.customFit,
              ),
            ),
            Gaps.vGap20,
            Container(
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: AppColors.colorF8,
              ),
              child: Row(
                children: <Widget>[
                  SizedBox(
                    width: 53,
                    child: Center(
                      child: Text(
                        countryCodeShow,
                        style:
                            TextStyle(color: AppColors.color333, fontSize: 13),
                      ),
                    ),
                  ),
                  Container(
                    width: 0.5,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.fromHex('#B0B1B4'),
                    ),
                  ),
                  Expanded(
                      child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: TextField(
                      style: TextStyle(
                        color: AppColors.color333,
                        fontSize: 13,
                        decoration: TextDecoration.none,
                        fontWeight: fontWeightRegular,
                      ),
                      decoration: InputDecoration(
                          isCollapsed: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          hintText: S.current.pleaseInputPhoneNumber,
                          hintStyle: const TextStyle(
                            color: AppColors.color999,
                          ),
                          border: InputBorder.none),
                      cursorColor: AppColors.primaryYellow,
                      keyboardType: TextInputType.number,
                      textInputAction: null,
                      onSubmitted: (text) {
                        //回车按钮
                        // setState(() {
                        //   if (widget.onSubmitted != null) {
                        //     widget.onSubmitted!(text);
                        //   }
                        // });
                      },
                      maxLines: 1,
                      inputFormatters: [LengthLimitingTextInputFormatter(10)],
                      onChanged: (textValue) {
                        setState(() {
                          legalInput = textValue.isNotEmpty &&
                              textValue.length >= 10; // 泰国手机号10位
                        });
                      },
                      controller: _editingController,
                      focusNode: null,
                    ),
                  ))
                ],
              ),
            ),
            Gaps.vGap20,
            BtnCustomWidget(
              title: S.current.getCodeVerification,
              titleColor: AppColors.colorFFF,
              titleSize: 14,
              minHeight: 40,
              onPressed: legalInput ? getPhoneCode : null,
            ),
            if (widget.enableSkip) ...[
              Gaps.vGap20,
              Center(
                child: InkWell(
                  child: Text(
                    S.current.skip,
                    style: TextStyle(
                      color: AppColors.color666,
                      fontSize: 15,
                    ),
                  ),
                  onTap: skipBinding,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  /// 获取验证码
  void getPhoneCode() async {
    final key = Constant.getSendCodeBindPhoneKey(
        countryCode: countryCode, phoneNumber: _editingController.text);
    // 判断倒计时是否有效
    final counterEffective = await Counter.counterIsEffective(id: key);
    // 倒计时有效，直接进入
    if (counterEffective == true) {
      turnToInputCodePage();
    }
    // 倒计时无效，重新发送验证码，开始倒计时
    else {
      context.showLoading();
      final result = await sendVerifyCodeByBindPhone(
          countryCode: countryCode, phoneNumber: _editingController.text);
      context.hideLoading();
      if (result == true) {
        turnToInputCodePage();
      }
    }
  }

  /// 跳转到验证码输入页面
  void turnToInputCodePage() {
    NavigatorUtils.push(
            context,
            BindPhoneInputCodePageRoute(
                countryCode: countryCode, phoneNumber: _editingController.text))
        .then((value) {
      // 如果任务完成，全部返回
      if (value is DialogPopValueOk) {
        context.router.pop(true);
      }
    });
  }

  void skipBinding() {
    SpUtil.putBool(UserPreferencesKey.skipBindingPhone, true);
    context.router.pop(true);
  }
}
