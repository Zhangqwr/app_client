import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';

/*
展示Loading视图
hidden 隐藏真实的Loading视图（特殊需求，有时列表内不需要展示对应的Loading状态）
*/
Widget showPlaceholderLoading({required BuildContext context, bool? hidden}) {
  List<Widget> widgets = [];
  if (hidden != true) {
    widgets.add(Image(
      width: duSetRadiusSize(232),
      image: AssetImage(Assets.images.loadingCommon.path),
    ));
    // widgets.add(const CircularProgressIndicator(
    //   color: AppColors.colorFFF,
    // ));
  }
  return buildCustomWidgetContainer(widgets);
}

/*
展示无数据视图（适用于列表，普通页面）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
*/
Widget showPlaceholderEmpty(
    {required BuildContext context, AssetGenImage? showImg, String? showText}) {
  return buildCustomWidgetContainer([
    Image(
      image: (showImg ?? Assets.images.placeholder.placeholderEmptyDefault)
          .toImageProvider,
    ),
    const SizedBox(
      height: 10,
    ),
    Text(
      showText ?? S.of(context).placeholderNoDataMsg,
      style: const TextStyle(color: AppColors.color333, fontSize: 14),
    )
  ]);
}

/*
展示加载错误视图（适用于列表，普通页面）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
onTap 加载回调
*/
Widget showPlaceholderError(
    {required BuildContext context,
    AssetGenImage? showImg,
    String? showText,
    GestureTapCallback? onTap}) {
  return buildCustomWidgetContainer([
    Image(
      image: (showImg ?? Assets.images.placeholder.placeholderNoNetwork)
          .toImageProvider,
    ),
    const SizedBox(
      height: 10,
    ),
    Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.screenPadding,
      ),
      child: Text(
        showText ?? S.of(context).placeholderErrorMsg,
        style: const TextStyle(color: AppColors.color333, fontSize: 12),
      ),
    ),
    const SizedBox(
      height: 10,
    ),
    Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BtnCustomWidget(
          title: S.of(context).placeholderErrorBtn,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
          radius: 6,
          titleColor: AppColors.colorFFF,
          titleSize: 15,
          onPressed: () {
            if (onTap != null) {
              onTap();
            }
          },
        ),
      ],
    ),
  ], onTap: onTap);
}

/*
展示无效视图（适用于列表，普通页面，eg:id为0的饰品）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
*/
Widget showPlaceholderInvalidData(
    {required BuildContext context, AssetGenImage? showImg, String? showText}) {
  return buildCustomWidgetContainer([
    Image(
      image: (showImg ?? Assets.images.placeholder.placeholderEmptyDefault)
          .toImageProvider,
    ),
    const SizedBox(
      height: 10,
    ),
    Text(
      showText ?? S.of(context).placeholderInvalidDataMsg,
      style: const TextStyle(color: AppColors.color333, fontSize: 14),
    )
  ]);
}

/*
展示饰品已售出视图（适用于饰品详情）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
onTap 加载回调
*/
Widget showPlaceholderInvalidGoods(
    {required BuildContext context,
    AssetGenImage? showImg,
    String? showText,
    GestureTapCallback? onTap}) {
  return buildCustomWidgetContainer([
    Image(
      image: (showImg ?? Assets.images.placeholder.placeholderEmptyDefault)
          .toImageProvider,
    ),
    const SizedBox(
      height: 10,
    ),
    Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.screenPadding,
      ),
      child: Text(
        showText ?? S.of(context).goodsHadSellDetailTips,
        style: const TextStyle(color: AppColors.color333, fontSize: 12),
      ),
    ),
    const SizedBox(
      height: 10,
    ),
    Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BtnCustomWidget(
          title: S.of(context).commonBtnTitleBack,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
          radius: 6,
          titleColor: AppColors.colorFFF,
          titleSize: 15,
          onPressed: () {
            if (onTap != null) {
              onTap();
            }
          },
        ),
      ],
    ),
  ], onTap: onTap);
}

/// 创建自定义视图的容器
Widget buildCustomWidgetContainer(List<Widget> children,
    {GestureTapCallback? onTap}) {
  return CustomGestureDetector(
    onTap: onTap,
    child: SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Expanded(
            child: SizedBox(),
            flex: 1,
          ),
          ...children,
          const Expanded(
            child: SizedBox(),
            flex: 2,
          ),
        ],
      ),
    ),
  );
}
