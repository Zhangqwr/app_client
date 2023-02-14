import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/level_details/model/selling_item_model.dart';
import 'package:cs2go_app/pages/stocks/model/selling_inventory.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_selling_list_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:cs2go_app/widgets/goods_2d_preview/goods_2d_preview.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 在售页在售列表的单个Item
class SpuPageSellingListItem extends StatelessWidget {
  final BuildContext context;
  final SellingItemModel model;
  final ValueChanged<Market> btnBuyAction;

  SpuPageSellingListItem(
      {required this.context, required this.model, required this.btnBuyAction});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        openDetailPage();
      },
      child: Container(
        color: AppColors.colorFFF,
        padding: const EdgeInsets.symmetric(
            vertical: 13, horizontal: Dimens.screenPadding),
        child: Column(
          children: [
            Row(
              children: <Widget>[
                // 物品图
                CustomGestureDetector(
                  onTap: () {
                    final image2D = model.base.view2d;
                    if (image2D != null) {
                      preview2DImage(
                          context: context,
                          hashName: model.base.marketHashName,
                          categoryType: model.base.categoryType,
                          url: image2D);
                    } else {
                      openDetailPage();
                    }
                  },
                  child: SizedBox(
                    width: AccessoryImageDimens.w152.customFit,
                    child: AccessorySellingListCover(
                      url: model.cover,
                      appId: model.appId,
                      view2dPositive: model.view2dPositive,
                      nameFlag: model.nameFlag,
                      borderRadius:
                          BorderRadius.all(Radius.circular(4.customFit)),
                    ),
                  ),
                ),
                Gaps.hGap8,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 价格
                      Row(
                        children: [
                          GetPriceShowWidget(
                              price: model.base.sellPrice,
                              priceSize: 28,
                              currency: model.base.currencyLocal,
                              currencySize: 24,
                              fontWeight: fontWeightMedium),
                          Gaps.hGap5,
                          // 打折前价格大于0并且比折后价格高时才显示
                          if (model.base.originalPrice > 0 &&
                              model.base.originalPrice > model.base.sellPrice)
                            Expanded(
                              child: Text(
                                '${model.base.currencyLocal?.toCurrencySymbol()}${model.base.originalPrice}',
                                textAlign: TextAlign.left,
                                softWrap: false,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: 22.customFit,
                                    color: AppColors.color999),
                              ),
                            ),
                        ],
                      ),
                      Gaps.vGap7,
                      // 商家信息
                      Row(
                        children: [
                          SizedBox(
                            width: 28.customFit,
                            height: 28.customFit,
                            child: ClipOval(
                              child: NetImage(
                                fit: BoxFit.cover,
                                placeholder: Assets
                                    .images.my.defaultAvatar.toImageProvider,
                                url: model.base.userAvatar,
                              ),
                            ),
                          ),
                          Gaps.hGap5,
                          Expanded(
                            child: Text(
                              model.base.userName.toString(),
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 24.customFit,
                                color: AppColors.color666,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                if (model.base.viewStatus == 2 ||
                    model.base.viewStatus == 3 ||
                    model.base.viewStatus == 4)
                  CustomGestureDetector(
                    onTap: () {
                      open3DAnalysisPage(
                          context: context,
                          appAsset: model.base.appAsset,
                          hashName: model.base.marketHashName,
                          name: model.base.localMarket,
                          categoryType: model.base.categoryType);
                    },
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(5, 12, 10, 12),
                      child: IconFont(
                        IconNames.icon_a_3_d_01,
                        size: 12,
                      ),
                    ),
                  ),

                itemOperationButton(
                  context,
                  model.base.accountId,
                  model.base,
                ),
              ],
            ),
            // 磨损印花信息
            AccessoryAbrasionSticker(
              exteriorValue: model.base.exteriorValue,
              stickerJson: model.base.stickerJson.toList(),
              phaseValue: model.base.phaseName,
              phaseColor: model.base.phaseColor,
            ),
          ],
        ),
      ),
    );
  }

  /// 打开详情页
  openDetailPage() {
    turnToSecondaryDetails(
        context: context,
        appAsset: model.base.appAsset,
        hashName: model.base.marketHashName,
        steamAppAsset: null,
        fromMarket: true);
  }

  /// 物品状态
  Widget itemOperationButton(
      BuildContext buildContext, int? accountId, Market item) {
    var isMe = defaultUserModel.isMe(accountId);

    if (!isMe) {
      // 按钮_购买
      return BtnCustomWidget(
        minWidth: 74,
        minHeight: 30,
        title: S.current.commonBtnTitleBuy,
        titleSize: 22.customFit,
        titleColor: AppColors.colorFFF,
        onPressed: () async {
          btnBuyAction(model.base);
        },
      );
    } else {
      // 按钮_改价
      return BtnCustomWidget(
        minWidth: 74,
        minHeight: 30,
        title: S.current.commonBtnTitleChangePrice,
        backgroundColor: Colors.transparent,
        borderColor: AppColors.primaryYellow,
        titleColor: AppColors.primaryYellow,
        onPressed: () async {
          /// TODO: 条件校验
          final route = ModifyPricePageRoute(
            items: [SellingInventory(item)],
          );
          NavigatorUtils.push(context, route);
        },
      );
    }
  }
}
