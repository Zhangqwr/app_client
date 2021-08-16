import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/gen/assets.gen.dart';
import 'package:guard/models/view_model/otp_model.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/routes/navigator_util.dart';
import 'package:guard/routes/routeName.dart';
import 'package:guard/utils/log_utils.dart';
import 'package:guard/widgets/toast.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';
import 'package:guard/constants/gaps.dart';
import 'package:guard/constants/pair.dart';

class AccountPage extends StatefulWidget {
  AccountPage({Key? key}) : super(key: key);

  @override
  _AccountPageState createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  bool lockInBackground = true;
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);


    return Theme(
        // Create a unique theme with "ThemeData"
        data: ThemeData(
        brightness:Brightness.dark,
    ),
    child:SettingsList(
      backgroundColor: AppColors.appBackground,
      lightBackgroundColor: AppColors.appBackground,
      darkBackgroundColor: AppColors.appBackground,
      sections: [
        CustomSection(
          child: Container(
            // 控件高度
            constraints: new BoxConstraints.expand(
              height: 306.0,
              width: double.infinity,
            ),
            //设置背景图片
            decoration: new BoxDecoration(
              image: new DecorationImage(
                image: new AssetImage(Assets.images.my.backgroundPic.path),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                Gaps.vGap32,
                Text(
                  '个人中心',
                  style: Style.white18,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 22, bottom: 8),
                  child: ClipOval(
                    child: model.user!.avatarUrl==null?FadeInImage(
                      placeholder:AssetImage(Assets.images.homeIconDefaultBusinessAvatar.path),
                      fit: BoxFit.contain,
                      image: AssetImage(Assets.images.homeIconDefaultBusinessAvatar.path),
                      width: 80.0,
                      height: 80.0,
                    ):FadeInImage(
                       placeholder:AssetImage(Assets.images.homeIconDefaultBusinessAvatar.path),
                      fit: BoxFit.contain,
                      image: NetworkImage(model.user!.avatarUrl??""),
                      width: 80.0,
                      height: 80.0,
                      ),
                  ),
                ),
                Gaps.vGap10,
                Text(
                  model.user!.nickName ?? '',
                  style: Style.white16,
                ),
                Gaps.vGap8,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeInImage(
                      placeholder:AssetImage(Assets.images.my.vbi.path),
                      fit: BoxFit.contain,
                      image: AssetImage(Assets.images.my.vbi.path),
                      width: 11.0,
                      height: 11.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 3.0),
                      child: Text(
                        model.user!.getBalance(),
                        style: TextStyle(color: AppColors.goldText),
                      ),
                    )
                  ],
                ),
                Gaps.vGap24,
                Container(
                  child: RichText(
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(
                        color: AppColors.subtitleText,
                      ),
                      text: "VSN链接:" + (model.user!.tradeUrl ?? ''),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Clipboard.setData(
                              ClipboardData(text: model.user!.tradeUrl ?? ''));
                          toastInfo('已复制到粘贴板');
                        },
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        SettingsSection(
          sectionBorderColor: Color.fromARGB(0, 0, 0, 0),
          dividerColor: AppColors.divider,
          tiles: [
            SettingsTile(
              title: '账号资料',
              backgroundColor: AppColors.settingCardBackground,
              trailing:
                  Icon(Icons.arrow_forward_ios, color: AppColors.settingArrow),
              leading: Image.asset(Assets.images.my.icon1.path,
                  width: 25, height: 25),
              titleTextStyle: TextStyle(color: AppColors.settingTitle),
              onPressed: (context) {
                Log.e("账号资料");
                NavigatorUtils.pushNamed(context, RouteName.infomation);
              },
            ),
            // SettingsTile(
            //   backgroundColor: AppColors.settingCardBackground,
            //   title: '交易设置',
            //   trailing:Icon(Icons.arrow_forward_ios, color: AppColors.settingArrow),
            //   leading: Image.asset(Assets.images.my.icon2.path,width: 30, height: 30),
            //   titleTextStyle: new TextStyle(color: AppColors.settingTitle),
            //   onPressed: (context) {
            //     Log.e("交易设置");
            //     NavigatorUtils.push(context, RouteName.tradeSettings);
            //   },
            // ),
            SettingsTile(
              backgroundColor: AppColors.settingCardBackground,
              title: '系统设置',
              trailing:
                  Icon(Icons.arrow_forward_ios, color: AppColors.settingArrow),
              leading: Image.asset(Assets.images.my.icon3.path,
                  width: 25, height: 25),
              titleTextStyle: TextStyle(color: AppColors.settingTitle),
              onPressed: (context) {
                Log.e("系统设置");
                NavigatorUtils.pushNamed(context, RouteName.settings);
              },
            ),
          ],
        ),
      ],
    ),
    );
  }
}
