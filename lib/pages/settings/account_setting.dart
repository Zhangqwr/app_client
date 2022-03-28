import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AccountSettingPage extends StatefulWidget {
  const AccountSettingPage({Key? key}) : super(key: key);

  @override
  _AccountSettingPageState createState() => _AccountSettingPageState();
}

class _AccountSettingPageState extends State<AccountSettingPage> {
  double avatarSize = 58;
  Color textColor = const Color(0xff666666);

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return MyWrap.myScaffold(
        S.of(context).settingAccount,
        context,
        ListView(children: <Widget>[
          const Divider(height: 1, color: AppColors.settingDivider),
          // 头像
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              children: [
                Text(S.of(context).avatar,
                    style: const TextStyle(
                        color: AppColors.color000,
                        fontSize: 17,
                        fontWeight: FontWeight.w500)),
                const Expanded(child: SizedBox()),
                Container(
                  margin: const EdgeInsets.only(right: 5),
                  width: avatarSize,
                  height: avatarSize,
                  color: Colors.transparent,
                  child: ClipOval(
                    child: NetImage(
                      fit: BoxFit.cover,
                      placeholder: Assets.images.my.defaultAvatar,
                      url: _userModel.avatar,
                    ),
                  ),
                ),
              ],
            ),
          ),
          dividerWidget(),
          // 昵称
          itemWidget(S.of(context).nickName, _userModel.showName, false, () {
            // NavigatorUtils.push(context, const ChangeNickNamePageRoute());
          }),
          dividerWidget(),
          // 手机号
          itemWidget(
              S.of(context).phoneNumber, _userModel.showPhone(context), true,
              () {
            NavigatorUtils.push(context, const BindPhonePageRoute());
          }),
          // dividerWidget(),
          // itemWidget('密码修改', '', true),
          // dividerWidget(),
          // itemWidget('实名认证', _userModel.showIdCard,
          //     _userModel.user?.verifyState != 1 ? true : false),
          dividerWidget(),
        ]));
  }

  Widget itemWidget(String titleText, String rightTitle, bool isShowArrow,
      GestureTapCallback? onTap) {
    Widget widget = GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent, // 这里加一个颜色
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Row(
          children: [
            Text(titleText,
                style: const TextStyle(
                    color: AppColors.color000,
                    fontSize: 17,
                    fontWeight: FontWeight.w500)),
            const Expanded(child: SizedBox()),
            Visibility(
              visible: rightTitle.isNotEmpty,
              maintainState: false,
              child: Container(
                margin: const EdgeInsets.only(right: 5),
                child: Text(
                  rightTitle,
                  style: TextStyle(color: textColor),
                ),
              ),
            ),
            Visibility(
                visible: isShowArrow,
                maintainState: false,
                child: const Icon(Icons.arrow_forward_ios,
                    color: AppColors.color000, size: 15))
          ],
        ),
      ),
    );
    return widget;
  }

  Widget dividerWidget() {
    Widget widget =
        const Divider(height: 1, color: AppColors.settingDivider, indent: 15);
    return widget;
  }
}
