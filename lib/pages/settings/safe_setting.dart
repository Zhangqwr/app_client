import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class SafePage extends StatelessWidget {
  const SafePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return MyWrap.myScaffold(
      "账号安全",
      context,
      MyWrap.mySettingsList(
        [
          SettingsTile(
            trailing: Container(
              width: 50,
              height: 50,
              color: Colors.transparent,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50), //圆角度数
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: model.showAvatar,
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: MaterialButton(
                    color: Colors.transparent,
                    onPressed: () {
                      NavigatorUtils.pushNamed(context, RouteName.mySettings);
                    },
                  ),
                ),
              ),
            ),
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.barBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: '个人头像',
            onPressed: (context) {
              NavigatorUtils.pushNamed(context, RouteName.steamSettings);
            },
          ),
          SettingsTile(
            trailing: Text(model.showName),
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.barBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: '个人昵称',
            onPressed: (context) {
              NavigatorUtils.pushNamed(context, RouteName.steamSettings);
            },
          ),
          SettingsTile(
            trailing: Text(model.showPhone),
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.barBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: '手机账号',
            onPressed: (context) {
              NavigatorUtils.pushNamed(context, RouteName.steamSettings);
            },
          ),
          // SettingsTile(
          //     subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
          //     trailing: null,
          //     iosChevron: null,
          //     titleTextStyle: TextStyle(color: AppColors.settingTitle),
          //     backgroundColor: AppColors.appBackground,
          //     title: '修改密码'
          // ),
          // SettingsTile(
          //   trailing: RichText(
          //     text:TextSpan(
          //         children: [
          //           TextSpan(
          //               text: model.showIdCard,
          //               style:TextStyle(
          //                 color:Colors.black
          //               )
          //           ),
          //           WidgetSpan(
          //               alignment: PlaceholderAlignment.middle,
          //
          //               child: Container(
          //                 margin: EdgeInsets.only(left:10.w),
          //                 child:IconFont(IconNames.icon_more,size: 14,color:'#aaa'),
          //               )
          //           ),
          //         ]
          //     ),
          //   ),
          //   iosChevron: null,
          //   subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
          //   backgroundColor: AppColors.barBackground,
          //   titleTextStyle: TextStyle(color: AppColors.settingTitle),
          //   title: '实名认证',
          //   onPressed: (context) {
          //     NavigatorUtils.push(context, IdentificationPageRoute(params: false));
          //   },
          // ),
        ],
      ),
    );
  }
}
