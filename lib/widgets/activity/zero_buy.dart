import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:cs2go_app/extensions/string.dart';

/// 零元购活动
class ZeroBuy<T> {
  final BuyExperienceResp data;
  final BuildContext context;

  ZeroBuy(this.data, this.context);

  // 放弃零元购活动
  static Future<bool> waiveBuyExperience() async {
    if (defaultUserModel.login()) {
      try {
        Response<PackBool> resp =
            await BaseNetWork.instance.openapi.getMeApi().waiveBuyExperience();
        if (resp.statusCode == 200 && resp.data!.code == 0) {
          return resp.data?.data ?? false;
        }
      } catch (_) {}
    }
    return false;
  }

  /// 创建SimpleDialog，并显示。
  /// 在需要移除时，调用AppDialog.dismiss(context, returnValue);
  Future<T?> present(BuildContext context) async {
    return showDialog<T>(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return _buildDialog();
      },
    );
  }

  /// 获取引导视图
  AssetImage getGuideImage() {
    // 默认使用英文
    AssetGenImage result = Assets.images.fitLanguage.zeroBuyTh;
    switch (currentLocale.localeEnum) {
      case SupportedLocales.zh:
        result = Assets.images.fitLanguage.zeroBuyZh;
        break;
      case SupportedLocales.th:
        result = Assets.images.fitLanguage.zeroBuyTh;
        break;
    }
    return result.toImageProvider;
  }

  Widget _buildDialog() {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 664.customFit,
          decoration: BoxDecoration(
              image: DecorationImage(
            fit: BoxFit.fill,
            image: getGuideImage(),
          )),
          child: AspectRatio(
            aspectRatio: 664 / 813,
            child: Stack(
              children: [
                // 放弃机会
                Positioned(
                    bottom: 0,
                    left: 104.customFit,
                    right: 104.customFit,
                    child: CustomGestureDetector(
                      onTap: () {
                        // 执行放弃操作
                        ZeroBuy.waiveBuyExperience().then((value) {
                          Navigator.of(context).pop(DialogPopValueCancel());
                        });
                      },
                      child: Container(
                        height: 60.customFit,
                      ),
                    )),
                // 立即体验
                Positioned(
                    bottom: 90.customFit,
                    left: 104.customFit,
                    right: 104.customFit,
                    child: CustomGestureDetector(
                      onTap: () {
                        Navigator.of(context).pop(DialogPopValueOk());
                      },
                      child: Container(
                        height: 80.customFit,
                      ),
                    )),
                // 饰品图片
                Positioned(
                    top: 330.customFit,
                    left: 222.customFit,
                    child: NetImage(
                      width: 220.customFit,
                      height: 165.customFit,
                      fit: BoxFit.contain,
                      url: SteamUtils.buildImage(withToken: data.imgUrl ?? ''),
                    )),
                // 饰品名称
                Positioned(
                    bottom: 270.customFit,
                    left: 104.customFit,
                    right: 104.customFit,
                    child: Text(
                      data.marketName ?? '',
                      textAlign: TextAlign.center,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 26.customFit,
                          color: AppColors.fromHex('#FFFBDE')),
                    )),
                // 饰品原价
                Positioned(
                    bottom: 205.customFit,
                    left: 375.customFit,
                    right: 104.customFit,
                    child: Text(
                      '${data.currency?.toCurrencySymbol()}${data.originalPrice ?? ''}',
                      textAlign: TextAlign.left,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          fontSize: 22.customFit,
                          color: AppColors.colorFFF),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
