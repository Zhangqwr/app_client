import 'dart:ui';

import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 兑换成功弹窗
exchangeSucceedDiolog({required BuildContext context}) {
  showDialog(
    context: context,
    useSafeArea: false,
    builder: (context) => ExchangeSucceedPage(),
  );
}

class ExchangeSucceedPage extends StatefulWidget {
  const ExchangeSucceedPage({Key? key}) : super(key: key);

  @override
  _ExchangeSucceedPageState createState() => _ExchangeSucceedPageState();
}

class _ExchangeSucceedPageState extends State<ExchangeSucceedPage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        children: [
          Container(
            width: 350,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.colorFFF,
            ),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    image: DecorationImage(
                      image: Assets.images.my.picExSucceedBg.toImageProvider,
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    children: [
                      IconFont(
                        IconNames.icon_complete_icon,
                        color: '#FFFFFF',
                        size: 31,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 12.0),
                        child: Text(
                          "恭喜您兑换成功",
                          style: TextStyle(
                            fontSize: 18,
                            decoration: TextDecoration.none,
                            color: AppColors.colorFFF,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.5),
                  child: Column(
                    children: [
                      Container(
                        width: 109.75,
                        margin: const EdgeInsets.only(top: 35, bottom: 10.5),
                        child: AccessoryImage(
                          aspectRatio: AccessoryImageDimens.ratio152_98,
                          url: SteamUtils.buildImage(
                              withToken:
                                  'https://community.akamai.steamstatic.com/economy/image/-9a81dlWLwJ2UUGcVs_nsVtzdOEdtWwKGZZLQHTxDZ7I56KU0Zwwo4NUX4oFJZEHLbXQ9QVcJY8gulRcQljHQva9hZ-BARJnLANopa6kPQku0KPLd24Xut6ykITfwKatNuLXxz8B6sEljOjC8d2j2A2w-RY_NmGhdpjVLFH8IfWz1Q'),
                          borderRadius: AccessoryImage.defaultBorderRadius,
                        ),
                      ),
                      Text(
                        'AWP（纪念品）| 巨龙传说）',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none,
                          color: AppColors.color333,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 19.0),
                        child: BtnCustomWidget(
                          title: '取出到steam',
                          titleColor: AppColors.colorFFF,
                          // 背景
                          titleSize: duSetFontSize(28),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          radius: 6,
                          titleFontWeight: fontWeightMedium,
                          onPressed: () async {},
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
