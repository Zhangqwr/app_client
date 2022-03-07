import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class MsgSettingPage extends StatefulWidget {
  const MsgSettingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _MsgSettingPageState createState() => _MsgSettingPageState();
}

class _MsgSettingPageState extends State<MsgSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  var ret1 = true;
  var ret2 = true;
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);

    return MyWrap.myScaffold(
      "交易设置",
      context,
      MyWrap.mySettingsList(
        [
          SettingsTile.switchTile(
            trailing: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            switchValue: ret1,
            title: '降价推送',
            onToggle: (bool value) {
              setState(() {
                ret1 = value;
              });
            },
          ),
          SettingsTile.switchTile(
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            trailing: null,
            onToggle: (bool value) {
              setState(() {
                ret2 = value;
              });
            },
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            title: '饰品到货推送',
            switchValue: ret2,
          ),
        ],
      ),
    );
  }
}
