import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';

abstract class ModifyPriceStockDate {
  /// 封面数据
  AccessoryCoverData get coverData;

  /// 标识物品来源. csgo or dota2
  int? get appId;

  /// 物品标识id
  int get assetId;

  String get appAsset;

  /// 名称
  String? get name;

  /// 售价
  double get price;

  /// 我提供的价格
  double? offer;

  /// 我提供的评论
  String? comment;

  /// 磨损
  double get abrasion;

  /// 印花
  List<SteamInventorySticker>? get stickers;
}

/// 用于显示修改价格的饰品
class ModifyPriceStock extends StatelessWidget with AccessoryBuilder {
  ModifyPriceStock({
    Key? key,
    required this.data,
    this.priceController,
    this.enableComment = false,
  }) : super(key: key);
  final ModifyPriceStockDate data;
  final bool enableComment;
  final TextEditingController? priceController;
  late final _commentController = TextEditingController(
    text: data.comment ?? '',
  );
  late final _defaultPriceController = TextEditingController(
    text: data.offer?.toString() ?? '',
  );

  TextEditingController get _priceController =>
      priceController ?? _defaultPriceController;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(Dimens.gap15),
      child: Column(
        children: [
          /// 图片
          SizedBox(
            height: AccessoryImageDimens.h136.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  flex: 1,
                  child: CustomGestureDetector(
                    onTap: () {
                      NavigatorUtils.push(
                        context,
                        SecondaryDetailsRoute(
                            appAsset: null,
                            steamAppAsset: data.appAsset,
                            fromMarket: false),
                      );
                    },
                    child: AccessoryImage(
                      url: data.coverData.cover,
                      aspectRatio: AccessoryImageDimens.ratio210_136,
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Flexible(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildNameText(text: data.name ?? ""),
                      RichTextBuilder.build(
                          '${S.current.referencePrice}{${data.price.toStringAsFixed(2).insertSymbolAtStart()}}'),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花、
          AccessoryAbrasionSticker(
            exteriorValue: data.abrasion,
            stickerJson: data.stickers,
          ),

          SizedBox(height: enableComment ? Dimens.gap8 : 0),

          /// 描述
          enableComment
              ? _buildGreyContainer(
                  TextField(
                    decoration: const InputDecoration(
                      hintText: '添加描述',
                      hintStyle: TextStyle(fontSize: 13),
                      border: InputBorder.none,
                    ),
                    style: const TextStyle(fontSize: 13),
                    controller: _commentController,
                    onChanged: (value) {},
                  ),
                )
              : Container(),
          const SizedBox(height: Dimens.gap8),
          _buildGreyContainer(
            PriceTextField(
              editingController: _priceController,
              builder: (
                BuildContext context,
                TextEditingController? editingController,
                TextInputType keyboardType,
                List<TextInputFormatter> inputFormatters,
                FocusNode focusNode,
              ) {
                return TextField(
                  keyboardType: keyboardType,
                  inputFormatters: inputFormatters,
                  controller: editingController,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    hintText: S.of(context).hintTextInputPrice,
                    hintStyle: const TextStyle(fontSize: 11),
                    border: InputBorder.none,
                  ),
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.primaryYellow),
                  textAlign: TextAlign.center,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreyContainer(Widget child) {
    return Container(
      height: 32,
      decoration: const BoxDecoration(
        color: Color(0xFFF3F4F4),
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Dimens.gap8),
        child: child,
      ),
    );
  }
}
