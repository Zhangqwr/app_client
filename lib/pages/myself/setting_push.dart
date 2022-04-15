import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// 消息推送界面单个设置的Model
class SettingPushModel extends Object {
  String key;
  String title;
  bool value;

  SettingPushModel(this.key, this.title, this.value);
}

// 消息推送设置界面
class SettingPushPage extends StatefulWidget {
  const SettingPushPage({Key? key}) : super(key: key);

  @override
  _SettingPushPageState createState() => _SettingPushPageState();
}

class _SettingPushPageState extends State<SettingPushPage> {
  List<SettingPushModel> items = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    items.add(SettingPushModel('cut_price', '降价推送', false));
    items.add(SettingPushModel('good_arrival', '饰品到货推送', false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(S.current.settingPush),
      ),
      body: ListView(
        children: _buildSettingItems(),
      ),
    );
  }

  List<Widget> _buildSettingItems() {
    List<Widget> widgets = [];
    widgets.add(const Text(
      '功能未实现',
      style: TextStyle(color: Colors.red),
    ));
    for (var element in items) {
      widgets.add(_buildPushSettingItem(element));
      if (items.last != element) {
        widgets.add(const Divider(
          height: 1,
        ));
      }
    }
    return widgets;
  }

  Widget _buildPushSettingItem(SettingPushModel item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        children: [
          const Expanded(child: Text('降价推送')),
          Transform.scale(
            scale: 1.0,
            child: CupertinoSwitch(
                activeColor: AppColors.primaryYellow,
                value: item.value,
                onChanged: (bool value) {
                  setState(() {
                    item.value = !item.value;
                  });
                }),
          ),
        ],
      ),
    );
  }
}
