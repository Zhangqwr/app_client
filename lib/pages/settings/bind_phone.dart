import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_marquee.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../components/custom_input/custom_input.dart';

/// 绑定手机号页面
class BindPhonePage extends StatefulWidget {
  const BindPhonePage({Key? key}) : super(key: key);

  @override
  _BindPhonePageState createState() => _BindPhonePageState();
}

class _BindPhonePageState extends State<BindPhonePage> {
  bool legalInput = false;
  bool legalCode = false;
  bool isBusy = false;
  final _phoneController = TextEditingController(text: '');
  final _codeController = TextEditingController(text: '');

  Future<bool> bindPhone(
      String? phone, String? code, String countryCode) async {
    // TODO: 国际化验证标准
    if (phone == null || phone.length < 11) {
      toastInfo(S.current.pleaseInputRealPhoneNumber);
      return false;
    }
    if (code == null || code.length < 6) {
      toastInfo(S.current.pleaseInputRealCodeVerification);
      return false;
    }

    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.bindPhone(
        bindPhoneReq: BindPhoneReq((b) => b
          ..phoneNumber = phone
          ..verifyCode = int.tryParse(code)
          ..countryCode = countryCode
          ..sendType = 6),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        toastInfo(S.of(context).bindPhoneNumberSuc);
        return true;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }

  // 发送验证码
  Future<bool> resendVerifyCode() async {
    try {
      final instance = BaseNetWork.instance.openapi.getLoginApi();
      var result = await instance.sendVerifyCode(
        verifyCodeSendReq: VerifyCodeSendReq(
          (b) => b
            ..phoneNumber = _phoneController.text
            ..sendType = 6,
        ),
      );
      if (result.data!.code == 0) {
        toastInfo(S.current.codeVerificationHadSend);
        EventTrackerSetting.clickBindPhoneSendCodeBtn();
        return true;
      } else {
        toastInfo(S.current.codeVerificationSendError);
        return false;
      }
    } catch (e) {
      toastInfo(S.current.codeVerificationSendError);
      return false;
    }
  }

  Future<bool> nullFunc() async {
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: const CustomBackButton(),
          title: Text(S.current.bindPhoneNumber),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: buildBody(context));
  }

  Widget buildBody(BuildContext context) {
    double itemHeight = 60;
    return SafeArea(
      child: Column(
        children: [
          /// 提示信息
          CustomMarqueeWidget(
            showText: S.current.bindPhoneRemindMsg,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Stack(
              children: [
                Row(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: itemHeight,
                          child: const Center(
                            child: Text(
                              "+86",
                              style: TextStyle(
                                  color: AppColors.color333, fontSize: 14),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: itemHeight,
                          child: Center(
                            child: Text(
                              S.current.codeVerification,
                              style: const TextStyle(
                                  color: AppColors.color333, fontSize: 14),
                            ),
                          ),
                        )
                      ],
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(
                            height: itemHeight,
                            child: Center(
                              child: CustomInput(
                                keyboardType: TextInputType.phone,
                                controller: _phoneController,
                                autofocus: true,
                                textColor: AppColors.color333,
                                hintText: S.current.inputPhoneNumber,
                                hintColor: AppColors.textGrey,
                                underLineColor: Colors.transparent,
                                inputFormatters: [
                                  FilteringTextInputFormatter.deny(
                                      RegExp(r"[\s]*$"))
                                ],
                                inputType: INPUT_TYPE.normal,
                                onChanged: (String val) {
                                  if (val.isEmpty || val.length < 11) {
                                    setState(() {
                                      legalInput = false;
                                    });
                                  } else {
                                    setState(() {
                                      legalInput = true;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            height: itemHeight,
                            child: Center(
                              child: CustomInput(
                                keyboardType: TextInputType.number,
                                // margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                                controller: _codeController,
                                autofocus: true,
                                textColor: AppColors.color333,
                                captchaColor: AppColors.primaryYellow,
                                hintText: S.current.inputCodeVerification,
                                hintColor: AppColors.textGrey,
                                underLineColor: Colors.transparent,
                                inputFormatters: [
                                  FilteringTextInputFormatter.deny(
                                      RegExp(r"[\s]*$"))
                                ],
                                inputType: INPUT_TYPE.captcha,
                                onTapCaptcha: (int s) {
                                  if (_phoneController.text.length < 11) {
                                    toastInfo(
                                        S.current.pleaseInputRealPhoneNumber);
                                    return nullFunc();
                                  }
                                  return resendVerifyCode();
                                },
                                onChanged: (String val) {
                                  if (val.isEmpty || val.length < 6) {
                                    setState(() {
                                      legalCode = false;
                                    });
                                  } else {
                                    setState(() {
                                      legalCode = true;
                                    });
                                  }
                                },
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
                // 模拟两条分割线
                Positioned(
                    top: itemHeight,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: AppColors.fromHex('#000000', alpha: 0.15),
                      height: 0.5,
                    )),
                Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: AppColors.fromHex('#000000', alpha: 0.15),
                      height: 0.5,
                    ))
              ],
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 15),
          //   child: Row(children: <Widget>[
          //     const Expanded(
          //       child: Text("+86"),
          //       flex: 2,
          //     ),
          //     Expanded(
          //       child: CustomInput(
          //         keyboardType: TextInputType.phone,
          //         // margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
          //         controller: _phoneController,
          //         autofocus: true,
          //         textColor: AppColors.color333,
          //         hintText: S.current.inputPhoneNumber,
          //         hintColor: AppColors.textGrey,
          //         underLineColor: AppColors.textGrey,
          //         inputFormatters: [
          //           FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
          //         ],
          //         inputType: INPUT_TYPE.normal,
          //
          //         onChanged: (String val) {
          //           if (val.isEmpty || val.length < 11) {
          //             setState(() {
          //               legalInput = false;
          //             });
          //           } else {
          //             setState(() {
          //               legalInput = true;
          //             });
          //           }
          //         },
          //       ),
          //       flex: 9,
          //     )
          //   ]),
          // ),
          // Padding(
          //   padding: EdgeInsets.only(left: 30.w, right: 30.w),
          //   child: Row(children: <Widget>[
          //     Expanded(
          //       child: Text(S.current.codeVerification),
          //       flex: 2,
          //     ),
          //     Expanded(
          //       child: CustomInput(
          //         keyboardType: TextInputType.number,
          //         // margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
          //         controller: _codeController,
          //         autofocus: true,
          //         textColor: AppColors.color333,
          //         captchaColor: AppColors.primaryYellow,
          //         hintText: S.current.inputCodeVerification,
          //         hintColor: AppColors.textGrey,
          //         underLineColor: AppColors.textGrey,
          //         inputFormatters: [
          //           FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
          //         ],
          //         inputType: INPUT_TYPE.captcha,
          //         onTapCaptcha: (int s) {
          //           if (_phoneController.text.length < 11) {
          //             toastInfo(S.current.pleaseInputRealPhoneNumber);
          //             return nullFunc();
          //           }
          //           return resendVerifyCode();
          //         },
          //         onChanged: (String val) {
          //           if (val.isEmpty || val.length < 6) {
          //             setState(() {
          //               legalCode = false;
          //             });
          //           } else {
          //             setState(() {
          //               legalCode = true;
          //             });
          //           }
          //         },
          //       ),
          //       flex: 9,
          //     ),
          //   ]),
          // ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
            child: Column(
              children: <Widget>[
                BtnCustomWidget(
                  title: S.current.confirmBinding,
                  titleColor: AppColors.colorFFF,
                  titleSize: 15,
                  minHeight: 42,
                  onPressed: legalInput && legalCode
                      ? () async {
                          // 手机号验证码绑定新手机
                          bool rs = await bindPhone(_phoneController.text,
                              _codeController.text, "86");
                          EventTrackerSetting.clickBindPhoneConfirmBtn(rs);
                          if (rs) {
                            var model = Provider.of<UserModel>(context);
                            model.refreshUserInfo();
                            Navigator.of(context).pop();
                          }
                        }
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
