import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/dialogs/logout_confirm_dialog.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/safe_area_bottom_single_button.dart';
import 'package:cs2go_app/widgets/scroll_activated_app_bar_elevation.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

/// 账号设置页面
class SystemSettingPage extends StatelessWidget {
  const SystemSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<UserModel>(
      builder: (context, user, child) {
        return MyWrap.customScaffold(
            context: context,
            title: S.of(context).settingAccount,
            body: Column(children: <Widget>[
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(top: 6),
                  children: [
                    settingItemWidget(S.of(context).accountMsg, '', true, false,
                        () {
                      NavigatorUtils.pushNamed(
                          context, RouteName.accountSetting);
                    }),
                    // Steam设置入口
                    settingItemWidget(S.of(context).mineMenuItemTitleSteamSet,
                        '', true, false, () {
                      NavigatorUtils.pushNamed(context, RouteName.steamSetting);
                    }),
                    settingItemWidget(S.of(context).settingLanguage,
                        S.of(context).languageCurrent, true, true, () {
                      NavigatorUtils.pushNamed(
                          context, RouteName.languageSetting);
                    }),
                    // 消息推送
                    // settingItemWidget(S.of(context).settingPush, '', true, () {
                    //   NavigatorUtils.pushNamed(context, RouteName.settingPushPage);
                    // }),
                    /// 获取FCM TOKEN，前往下面链接进行单个推送测试
                    /// https://console.firebase.google.com/project/cs2go-346009/notification/compose?campaignId=3271791258933316654&dupe=true
                    if (!Env.envConfig.isReleaseMode)
                      settingItemWidget('获取FCM TOKEN', '', true, true,
                          () async {
                        context.showLoading();
                        try {
                          final token =
                              await FirebaseMessaging.instance.getToken();
                          await Clipboard.setData(ClipboardData(text: token));
                          Log.d("FCM TOKEN: $token");
                          toastInfo('FCM TOKEN 已经复制到剪切板');
                        } catch (e) {
                          toastInfo(e.toString());
                        }
                        context.hideLoading();
                      }),
                    Gaps.vGap8,
                    // 手机号
                    settingItemWidget(S.of(context).phoneNumber,
                        user.showPhone(context), true, true, () {
                      EventTrackerSetting.clickBindPhoneBtn(
                          user.user?.phoneNumber != null);
                      NavigatorUtils.push(
                          context, BindPhoneInputNumberPageRoute());
                    }),
                    Gaps.vGap8,
                    // 关于
                    settingItemWidget(
                        S.of(context).settingAbout, '', true, true, () {
                      NavigatorUtils.pushNamed(context, RouteName.about);
                    })
                  ],
                ),
              ),
              // 退出登录按钮
              if (user.login())
                SafeAreaBottomSingleButton(
                  title: S.of(context).logOut,
                  onPressed: () async {
                    // 准备退出
                    EventTrackerSetting.clickLogoutBtn();
                    final result = await presentLogoutConfirmDialog(context);
                    if (result != true) {
                      return;
                    }
                    // 确定退出
                    EventTrackerSetting.logoutPanelConfirm();
                    context.showLoading();
                    final ret = await user.logout();
                    context.hideLoading();
                    if (ret) {
                      context.router.popUntilRoot();
                    } else {
                      toastInfo(S.of(context).logOutError);
                    }
                  },
                ),
            ]));
      },
    );
  }
}

/*
创建设置列表样式Item
title 标题
value 内容
isShowArrow 是否显示箭头
onTap 点击回调
 */
Widget settingItemWidget(String title, String value, bool isShowArrow,
    bool isLastOne, GestureTapCallback? onTap) {
  Widget widget = GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            color: AppColors.colorFFF, // 这里加一个颜色
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Row(
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.color333, fontSize: 13)),
                const Expanded(child: SizedBox()),
                Visibility(
                  visible: value.isNotEmpty,
                  maintainState: false,
                  child: Container(
                    margin: const EdgeInsets.only(right: 5),
                    child: Text(
                      value,
                      style: const TextStyle(
                          color: AppColors.color666, fontSize: 13),
                    ),
                  ),
                ),
                Visibility(
                    visible: isShowArrow,
                    maintainState: false,
                    child: const Icon(Icons.arrow_forward_ios,
                        color: AppColors.color666, size: 13))
              ],
            ),
          ),
          isLastOne
              ? Container()
              : const Divider(
                  height: 1, color: AppColors.settingDivider, indent: 0)
        ],
      ));
  return widget;
}
