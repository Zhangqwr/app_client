import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 账号设置页面
class SystemSettingPage extends StatelessWidget {
  const SystemSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: Text(S.of(context).settingAccount),
      ),
      body: Column(children: <Widget>[
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(top: 6),
            children: [
              settingItemWidget(S.of(context).accountMsg, '', true,false,() {
                NavigatorUtils.pushNamed(context, RouteName.accountSettings);
              }),
              // Steam设置入口
              settingItemWidget(
                  S.of(context).mineMenuItemTitleSteamSet, '', true,false, () {
                NavigatorUtils.pushNamed(context, RouteName.steamSettings);
              }),
              settingItemWidget(S.of(context).settingLanguage,
                  S.of(context).languageCurrent, true,true, () {
                NavigatorUtils.pushNamed(context, RouteName.languageSettings);
              }),
              // 消息推送
              // settingItemWidget(S.of(context).settingPush, '', true, () {
              //   NavigatorUtils.pushNamed(context, RouteName.settingPushPage);
              // }),

              Gaps.vGap8,
              settingItemWidget(S.of(context).settingAbout, '', true,true, () {
                NavigatorUtils.pushNamed(context, RouteName.about);
              })
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 50, left: 20, right: 20),
          child: BtnCustomWidget(
              title: S.of(context).logOut,
              titleColor: AppColors.colorFFF,
              titleSize: 14,
              minHeight: 40,
              onPressed: () {
                AppDialog(
                  barrierDismissible: false,
                  title: 'CS2GO',
                  content: S.of(context).sureLogOut,
                  actions: [
                    AppDialogAction.cancel(
                      onTap: () {
                        context.router.pop();
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () async {
                        context.showLoading();
                        final ret = await _userModel.logout();
                        context.hideLoading();
                        if (ret) {
                          context.router.popUntilRoot();
                        } else {
                          toastInfo(S.of(context).logOutError);
                        }
                      },
                    ),
                  ],
                ).present(context);
              }),
        ),
      ]),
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
Widget settingItemWidget(
    String title, String value, bool isShowArrow,bool isLastOne,GestureTapCallback? onTap) {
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
          isLastOne ? Container() : const Divider(height: 1, color: AppColors.settingDivider, indent: 0)
        ],
      ));
  return widget;
}
