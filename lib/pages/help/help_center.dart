import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';

class HelpCenter extends StatelessWidget {
  const HelpCenter({Key? key}) : super(key: key);

  static const List<List<String>> helpData = [
    [
      '1、如何绑定令牌？',
      '如何绑定令牌？',
      '选择您想绑定令牌的vsn账号登录vsn app，点击首页右下角「+」绑定令牌，验证身份后，即可绑定成功，绑定后无交易冷却时间。'
    ],
    [
      '2、如何解绑令牌？',
      '如何解绑令牌？',
      '1.在绑定设备中解绑，您只需要在令牌设备上登录需要解绑的账号，在令牌详情中点击移除令牌，通过验证后，即可解绑令牌\n\n2.在非绑定设备中解绑，登录账号在输入验证码页面，点击「无法获取令牌验证码」选择解绑方式，可使用手机验证码和救援代码解绑（非首次绑定令牌，会有3天的确认功能冻结时间）'
    ],
    [
      '3、确认功能无法操作？',
      '确认功能无法操作？',
      '1.您需要在登录账号的令牌绑定设备中操作确认\n2.非首次绑定令牌，会有3天的确认功能冻结时间'
    ],
    ['4、需要人工客服帮助？', '需要人工客服帮助？', '请联系qq：2285542450'],
  ];

  SettingsTile _tile(int idx) {
    return SettingsTile(
        trailing: null,
        iosChevron: null,
        subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
        backgroundColor: AppColors.appBackground,
        titleTextStyle: const TextStyle(color: AppColors.settingTitle),
        title: helpData[idx][0],
        onPressed: (context) {
          NavigatorUtils.push(context, HelpDetailRoute(idx: idx));
        });
  }

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
        S.of(context).mineMenuItemTitleHelpCenter,
        context,
        Theme(
          // Create a unique theme with "ThemeData"
          data: ThemeData(
            brightness: Brightness.dark,
          ),
          child: MyWrap.mySettingsList([
            _tile(0),
            _tile(1),
            _tile(2),
            _tile(3),
          ]),
        ));
  }
}
