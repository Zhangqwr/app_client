import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/shop/widgets/open_close_setting.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';

class ShopSettingPage extends StatelessWidget with AppbarBuilder {
  const ShopSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '店铺设置'),
      backgroundColor: AppColors.appBackground,
      body: ListView(
        children: const [
          OpenCloseSetting(),
        ],
      ),
    );
  }
}
