import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/settings/verification_code_timer_widget.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

/// 绑定手机号（输入验证码页面）
class BindPhoneInputCodePage extends StatefulWidget {
  final String countryCode;
  final String phoneNumber;

  const BindPhoneInputCodePage(
      {Key? key, required this.countryCode, required this.phoneNumber})
      : super(key: key);

  @override
  _BindPhoneInputCodePageState createState() => _BindPhoneInputCodePageState();
}

class _BindPhoneInputCodePageState extends State<BindPhoneInputCodePage> {
  var legalInput = false;

  final _editingController = TextEditingController(text: '');

  /// 验证码错误
  String? codeErrorMsg;

  @override
  Widget build(BuildContext context) {
    final key = Constant.getSendCodeBindPhoneKey(
        countryCode: widget.countryCode, phoneNumber: widget.phoneNumber);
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
              S.current.bindPhoneInputCodeDescribe,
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
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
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
                            hintText: S.current.pleaseInputVerificationCode,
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
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(
                              Constant.phoneVerificationCodeLength)
                        ],
                        onChanged: (textValue) {
                          setState(() {
                            codeErrorMsg = null;
                            legalInput = textValue.isNotEmpty &&
                                textValue.length >=
                                    Constant.phoneVerificationCodeLength;
                          });
                        },
                        controller: _editingController,
                        focusNode: null,
                      ),
                    ),
                  ),
                  VerificationCodeTimerWidget(
                    keyCounter: key,
                    callbackMethod: sendPhoneCode,
                  ),
                  Gaps.hGap12,
                ],
              ),
            ),
            if (codeErrorMsg != null) ...[
              Gaps.vGap10,
              Text(
                codeErrorMsg ?? '',
                style: TextStyle(
                  color: AppColors.alarmRed,
                  fontSize: 26.customFit,
                ),
              )
            ],
            Gaps.vGap20,
            BtnCustomWidget(
              title: S.current.confirmBinding,
              titleColor: AppColors.colorFFF,
              titleSize: 14,
              minHeight: 40,
              onPressed: legalInput ? bindPhoneMethod : null,
            )
          ],
        ),
      ),
    );
  }

  /// 绑定手机号
  void bindPhoneMethod() async {
    context.showLoading();
    final result = await bindPhone(
        widget.phoneNumber, _editingController.text, widget.countryCode);
    context.hideLoading();
    EventTrackerSetting.clickBindPhoneConfirmBtn(result);
    if (result) {
      defaultUserModel.refreshUserInfo();
      // 通知前页面，任务完成，全部返回
      context.router.pop(DialogPopValueOk());
    }
  }

  Future<bool> bindPhone(
      String? phone, String? code, String countryCode) async {
    // TODO: 国际化验证标准
    if (phone == null || phone.length < 10) {
      toastInfo(S.current.pleaseInputRealPhoneNumber);
      return false;
    }
    if (code == null || code.length < Constant.phoneVerificationCodeLength) {
      toastInfo(S.current.pleaseInputRealCodeVerification);
      return false;
    }

    final api = BaseNetWork.instance.openapi.getAccountApi();

    /// 1：绑定手机号；2：换绑手机；
    int sendType = defaultUserModel.user?.phoneNumber == null ? 1 : 2;
    try {
      Response<PackBool> resp = await api.bindPhone(
        verifyCodeCheckReq: VerifyCodeCheckReq((b) => b
          ..sendType = sendType
          ..countryPrefix = countryCode
          ..phoneNumber = phone
          ..verifyCode = code),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        toastInfo(S.of(context).bindPhoneNumberSuc);
        return true;
      } else {
        setState(() {
          codeErrorMsg = resp.data?.msg ??
              S.current.errorTipsVerificationCodePleaseInputAgain;
        });
      }
    } catch (e) {
      toastInfo(e.asErrorString());
    }
    return false;
  }

  /// 重新发送验证码
  Future<bool> sendPhoneCode() async {
    final result = await sendVerifyCodeByBindPhone(
        countryCode: widget.countryCode, phoneNumber: widget.phoneNumber);
    return result;
  }
}
