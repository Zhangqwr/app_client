import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/slivers.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

// 页面_修改昵称
class ChangeNickNamePage extends StatefulWidget {
  const ChangeNickNamePage({Key? key}) : super(key: key);

  @override
  _ChangeNickNamePageState createState() => _ChangeNickNamePageState();
}

class _ChangeNickNamePageState extends State<ChangeNickNamePage> {
  late TextEditingController _textFieldController;
  final InputBorder? border = UnderlineInputBorder(
      borderSide: BorderSide(color: AppColors.fromHex('#2A2A33'), width: 2));
  late String lastedNickName;

  @override
  void initState() {
    super.initState();

    var _userModel = Provider.of<UserModel>(context, listen: false);
    lastedNickName = _userModel.showName;
    _textFieldController = TextEditingController(text: lastedNickName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text('修改昵称'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            singleSliverWidget(SizedBox(
              height: 140.h,
            )),
            singleSliverWidget(Text(
              '给自己\n起一个名字吧',
              style: TextStyle(
                  color: AppColors.fromHex('#2B2B33'),
                  fontSize: 23,
                  fontWeight: fontWeightBold),
            )),
            singleSliverWidget(TextField(
                textAlignVertical: TextAlignVertical.center,
                controller: _textFieldController,
                style: TextStyle(
                  color: AppColors.fromHex("#282831"),
                  fontSize: 16,
                  decoration: TextDecoration.none,
                  fontWeight: fontWeightBold,
                ),
                // onChanged: (textValue) {
                //   setState(() {
                //
                //   });
                // },
                maxLength: 14,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  isCollapsed: true,
                  border: border,
                  focusedBorder: border,
                  fillColor: Colors.transparent,
                  filled: true,
                  errorText: "",
                  errorBorder: border,
                  focusedErrorBorder: border,
                  hintText: "请输入昵称",
                  hintMaxLines: 1,
                  hintStyle: const TextStyle(color: Colors.black38),
                ))),
            singleSliverWidget(Text(
              '昵称必须在4~14个字符以内，可以包含数字，英文，中文，三个月内只能修改一次。\n\n（请勿带有辱骂，广告，诱导等词语，违规者将被封禁账号）',
              style: TextStyle(
                color: AppColors.fromHex('#181723'),
                fontSize: 12,
              ),
            )),
            singleSliverWidget(SizedBox(
              height: 70.h,
            )),
            singleSliverWidget(BtnCustomWidget(
              title: '确认',
              titleSize: 11,
              titleFontWeight: fontWeightBold,
              radius: 6,
              padding: const EdgeInsets.symmetric(vertical: 16),
              onPressed: () {
                if (_textFieldController.value.text.isEmpty) {
                  toastInfo('请输入昵称');
                  return;
                }
                if (_textFieldController.value.text.length < 4 ||
                    _textFieldController.value.text.length > 14) {
                  toastInfo('请输入有效的昵称');
                  return;
                }
                if (lastedNickName == _textFieldController.value.text) {
                  // 没有修改
                  NavigatorUtils.goBack(context);
                } else {
                  toastInfo('接口未实现，待完成');
                }
              },
            ))
          ],
        ),
      ),
    );
  }
}
