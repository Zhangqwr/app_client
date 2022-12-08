import 'dart:ui';

import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/myself/diolog/exchange_succeed.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/*
* 兑换中心
*/

/// 流水明细页面
class ExchangeCodePage extends StatefulWidget {
  const ExchangeCodePage({Key? key}) : super(key: key);

  @override
  _ExchangeCodePageState createState() => _ExchangeCodePageState();
}

class _ExchangeCodePageState extends State<ExchangeCodePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          SizedBox(
            width: 750.w,
            child: Image(
              fit: BoxFit.fitWidth,
              image: Assets.images.my.picExChangeBg.toImageProvider,
            ),
          ),
          Column(
            children: [
              /// appBar
              AppBar(
                leading: const CustomBackButton(lightColor: true),
                systemOverlayStyle: SystemUiOverlayStyle.light,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: Text('兑换码', style: TextStyle(color: AppColors.colorFFF)),
              ),
              // 输入兑换码 input 框
              Container(
                width: double.infinity,
                height: 260,
                margin: EdgeInsets.only(
                    left: Dimens.screenPaddingBig,
                    right: Dimens.screenPaddingBig,
                    top: 62),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: Assets.images.my.picExCodeBg.toImageProvider,
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                // 输入兑换码 input 框
                child: exChangeInput(),
              ),
              // 兑换记录标题
              Padding(
                padding: const EdgeInsets.only(top: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'asset/images/my/title_ex.png',
                      width: 8.49,
                      height: 8.49,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                      child: Text(
                        '兑换记录',
                        style: TextStyle(
                            fontSize: 16.0, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Image.asset(
                      'asset/images/my/title_ex.png',
                      width: 8.49,
                      height: 8.49,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(
                      left: Dimens.screenPadding,
                      right: Dimens.screenPadding,
                      top: 17),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    color: AppColors.colorFFF,
                  ),
                  child: ListView.separated(
                    padding: EdgeInsets.only(top: 0),
                    itemCount: 20,
                    separatorBuilder: (context, index) => const Divider(
                      height: 1,
                      thickness: 0,
                      color: AppColors.loginInputBorderColor,
                    ),
                    itemBuilder: (context, index) {
                      return exOrderList();
                    },
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 输入兑换码 input 框
  Widget exChangeInput() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Text(
            '输入兑换码',
            style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w600,
                color: AppColors.color333),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
              left: Dimens.screenPaddingBig,
              right: Dimens.screenPaddingBig,
              top: 25),
          child: TextField(
            style: TextStyle(
              color: AppColors.color333,
              decoration: TextDecoration.none,
            ),
            decoration: InputDecoration(
              isCollapsed: true,
              hintStyle: const TextStyle(
                color: AppColors.color666,
              ),
              hintText: '请输入兑换码',
              fillColor: Color(0x14000000),
              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide.none),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            ),
            onSubmitted: (text) {
              //回车按钮
              setState(() {
                print('object111');
              });
            },
            maxLines: 1,
            inputFormatters: [LengthLimitingTextInputFormatter(50)],
            onChanged: (textValue) {
              print('object2222');
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
              left: Dimens.screenPaddingBig,
              right: Dimens.screenPaddingBig,
              top: 20),
          child: BtnCustomWidget(
            title: '确认兑换',
            titleColor: AppColors.colorFFF,
            // 背景
            titleSize: duSetFontSize(28),
            padding: const EdgeInsets.symmetric(vertical: 13),
            radius: 6,
            titleFontWeight: fontWeightMedium,
            onPressed: () async {
              /// 兑换成功的弹窗
              exchangeSucceedDiolog(context: context);
            },
          ),
        ),
      ],
    );
  }

  /// 兑换记录列表
  Widget exOrderList() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 13.5),
      child: Row(
        children: [
          Expanded(
            child: AccessoryImage(
              aspectRatio: AccessoryImageDimens.ratio152_98,
              url: SteamUtils.buildImage(
                  withToken:
                      'https://community.akamai.steamstatic.com/economy/image/-9a81dlWLwJ2UUGcVs_nsVtzdOEdtWwKGZZLQHTxDZ7I56KU0Zwwo4NUX4oFJZEHLbXQ9QVcJY8gulRcQljHQva9hZ-BARJnLANopa6kPQku0KPLd24Xut6ykITfwKatNuLXxz8B6sEljOjC8d2j2A2w-RY_NmGhdpjVLFH8IfWz1Q'),
              borderRadius: AccessoryImage.defaultBorderRadius,
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.only(right: 12.0, left: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AWP（纪念品）| 巨龙传说 (略有磨损AW)',
                    softWrap: true,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.color000,
                    ),
                  ),
                  const SizedBox(
                    height: Dimens.gap7,
                  ),
                  Text(
                    '2022-2-23 22:34 过期',
                    softWrap: true,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.color666,
                    ),
                  ),
                ],
              ),
            ),
          ),
          BtnCustomWidget(
            title: '取出饰品',
            titleColor: AppColors.colorFFF,
            titleSize: duSetFontSize(24),
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
            radius: 2,
            titleFontWeight: fontWeightMedium,
            onPressed: () async {
              print('object');
            },
          ),
        ],
      ),
    );
  }
}
