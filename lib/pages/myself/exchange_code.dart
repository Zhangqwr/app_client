import 'dart:ui';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/myself/diolog/exchange_succeed.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';

/*
* 兑换中心
*/

// class RedeemListModel extends ViewStateRefreshListModel<RedeemCodeResponse> {
//   @override
//   Future<List<RedeemCodeResponse>> loadData({int pageNum = 1}) async {
//     final api = BaseNetWork.instance.openapi.getRedeemCodeApi();
//     final resp = await api.redeemCodeList(page: pageNum);
//     if (resp.statusCode == 200 && resp.data!.code == 0) {
//       return resp.data!.items.asList();
//     }
//     return [];
//   }
// }

class ExchangeCodePage extends StatefulWidget {
  const ExchangeCodePage({Key? key}) : super(key: key);

  @override
  _ExchangeCodePageState createState() => _ExchangeCodePageState();
}

class _ExchangeCodePageState extends State<ExchangeCodePage> {
  late final _controller = TextEditingController();

  /// 页面数据(分组之后的)
  List<RedeemCodeResponse> redeemList = [];

  Future<void> getRedeemRecordlist() async {
    final api = BaseNetWork.instance.openapi.getRedeemCodeApi();
    try {
      final resp = await api.redeemCodeList();

      if (resp.data != null && resp.data!.code == 0) {
        setState(() {
          redeemList = resp.data?.data?.toList() as List<RedeemCodeResponse>;
        });
      }
    } catch (e) {
      Log.d(e);
    }
  }

  @override
  void initState() {
    super.initState();
    getRedeemRecordlist();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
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
              // 输入兑换码 input 框 背景图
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
                    itemCount: redeemList.length,
                    separatorBuilder: (context, index) => const Divider(
                      height: 1,
                      thickness: 0,
                      color: AppColors.loginInputBorderColor,
                    ),
                    itemBuilder: (context, index) {
                      final item = redeemList![index];
                      return exOrderList(item);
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

        /// 兑换奖励的输入框
        Padding(
          padding: const EdgeInsets.only(
              left: Dimens.screenPaddingBig,
              right: Dimens.screenPaddingBig,
              top: 25),
          child: TextField(
            controller: _controller,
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
            maxLines: 1,
            inputFormatters: [
              FilteringTextInputFormatter.deny(RegExp('[^a-zA-Z0-9_]'))
            ],
          ),
        ),

        /// 确认兑换  按钮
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
              if (_controller.text != '') {
                try {
                  final instance =
                      BaseNetWork.instance.openapi.getRedeemCodeApi();
                  final resp = await instance.redeemRedeemCode(
                      redeemCode: _controller.text);
                  if (resp.data != null && resp.data!.code == 0) {
                    /// 兑换成功的弹窗
                    exchangeSucceedDiolog(
                      context: context,
                      awardData: resp.data?.data as RedeemCodeResponse,
                    );
                  }
                } catch (_) {
                  /// 兑奖失败清空输入框内容
                  _controller.text = '';
                  toastInfo('接口请求失败错误，具体不祥');
                }
              } else {
                toastInfo('请输入兑换码');
              }
            },
          ),
        ),
      ],
    );
  }

  /// 兑换记录列表
  Widget exOrderList(RedeemCodeResponse data) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 13.5),
      child: Row(
        children: [
          Expanded(
            child: AccessoryImage(
              aspectRatio: AccessoryImageDimens.ratio152_98,
              url: SteamUtils.buildImage(
                withToken: (data.icon),
              ),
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
                    data.title.toString(),
                    softWrap: true,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.color000,
                    ),
                  ),
                  const SizedBox(
                    height: Dimens.gap20,
                  ),
                  Text(
                    data.expireTime?.formattedByYYYYMMDDHHMMSS ?? '',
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
