import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

/// 修改价格定义的数据接口
abstract class ModifyPriceStockDate {
  /// 封面数据
  AccessoryCoverData get coverData;

  /// marketHashName
  String? get marketHashName;

  /// 通过marketHashName分组后的条目
  List<ModifyPriceStockDate>? children;

  /// 标识物品来源. csgo or dota2
  int? get appId;

  /// 物品标识id
  int get assetId;

  String get appAsset;

  /// 名称
  String? get name;

  /// dqf售价，用于定价
  double get dqfPrice;

  /// steam售价，用于定价
  double get steamPrice;

  String get currency;

  /// 我提供的价格
  double? offer;

  /// 我提供的评论
  String? comment;

  /// 磨损
  double get abrasion;

  /// 印花
  List<SteamInventorySticker>? get stickers;

  /// 款式
  String? get phaseName;

  /// 款式颜色
  String? get phaseColor;

  String? failReason;
}

/// 用于显示修改价格的饰品
class ModifyPriceStock extends StatelessWidget with AccessoryBuilder {
  ModifyPriceStock({
    Key? key,
    required this.data,
    this.priceController,
    this.enableComment = false,
    this.priceFocusNode,
  }) : super(key: key);
  final ModifyPriceStockDate data;
  final bool enableComment;
  final TextEditingController? priceController;
  final FocusNode? priceFocusNode;
  late final _commentController = TextEditingController(
    text: data.comment ?? '',
  );
  late final _defaultPriceController = TextEditingController(
    text: data.offer?.toString() ?? '',
  );

  TextEditingController get _priceController =>
      priceController ?? _defaultPriceController;

  FocusNode? get _priceFocusNode => priceFocusNode;

  int get groupCount => (data.children?.length ?? 0) + 1;
  bool get groupMode => groupCount > 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(Dimens.gap15),
      child: Column(
        children: [
          /// 图片
          SizedBox(
            height: AccessoryImageDimens.hW210.customFit,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomGestureDetector(
                  onTap: () {
                    /// 折叠不提供调整功能
                    if (data.children != null && data.children!.isNotEmpty) {
                      return;
                    }
                    turnToSecondaryDetails(
                        context: context,
                        appAsset: null,
                        hashName: null,
                        steamAppAsset: data.appAsset);
                  },
                  child: (data.children != null && data.children!.isNotEmpty)
                      ? AspectRatio(
                          aspectRatio: AccessoryImageDimens.ratio_w210,
                          child: Stack(
                            children: [
                              SizedBox(
                                height: AccessoryImageDimens.hW210.customFit,
                              ),
                              Positioned(
                                left: 0,
                                top: 0,
                                right: 4,
                                bottom: 4,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(4),
                                    ),
                                    color: AppColors.fromHex("#F0F2F3"),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 4,
                                top: 4,
                                right: 0,
                                bottom: 0,
                                child: AccessoryImage(
                                  url: data.coverData.cover,
                                  appId: data.coverData.appId,
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(4),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      : AccessoryImage(
                          url: data.coverData.cover,
                          appId: data.coverData.appId,
                          aspectRatio: AccessoryImageDimens.ratio_w210,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(4),
                          ),
                        ),
                ),
                Gaps.hGap10,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNameAndNumber(),
                      Spacer(),
                      RichTextBuilder.build(
                        '${S.current.steamReferencePrice} {${data.steamPrice.toStringAsFixed(2).insertSymbolAtStart()}}',
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花、款式，在合并模式不显示
          if (!groupMode)
            AccessoryAbrasionSticker(
              exteriorValue: data.abrasion,
              stickerJson: data.stickers,
              phaseValue: data.phaseName,
              phaseColor: data.phaseColor,
            ),

          /// 描述
          if (!groupMode && enableComment) ...[
            Gaps.vGap8,
            _buildGreyContainer(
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
            ),
          ],
          const SizedBox(height: Dimens.gap8),
          if (data.failReason != null)
            Container(
              color: AppColors.fromHex("#F43040").withOpacity(0.12),
              height: 30,
              alignment: Alignment.center,
              child: Text(
                data.failReason!,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.fromHex("#F43040"),
                ),
              ),
            )
          else
            PriceTextField(
              editingController: _priceController,
              focusNode: _priceFocusNode,
              currency: data.currency,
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
                    isDense: true,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: Dimens.screenPadding,
                      vertical: 8,
                    ),
                    fillColor: AppColors.textFieldBackground,
                    enabledBorder: _outlineInputBorder,
                    focusedBorder: _outlineInputBorder,
                    disabledBorder: _outlineInputBorder,
                    errorBorder: _outlineInputBorder,
                    focusedErrorBorder: _outlineInputBorder,
                    hintText: S.of(context).hintTextInputPrice,
                    hintStyle: const TextStyle(fontSize: 15),
                    border: InputBorder.none,
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.primaryYellow,
                  ),
                  textAlign: TextAlign.center,
                );
              },
            )
        ],
      ),
    );
  }

  final OutlineInputBorder _outlineInputBorder = const OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(4),
    ),
    borderSide: BorderSide(
      color: AppColors.textFieldBackground,
    ),
  );

  Widget _buildGreyContainer(Widget child) {
    return Container(
      height: 37,
      decoration: const BoxDecoration(
        color: Color(0xFFF3F4F4),
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
      child: child,
      alignment: Alignment.center,
    );
  }

  Widget _buildNameAndNumber() {
    if (groupCount > 1)
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            // child: buildNameText(text: data.name ?? "", opacity: 1.0),
            child: Text(
              data.name ?? "",
              style: TextStyle(
                color: Colors.black,
                fontSize: 26.customFit,
                height: 1.1,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Gaps.hGap10,
          Text(
            "x ${groupCount}",
            style: TextStyle(fontSize: 13),
          )
        ],
      );
    return buildNameText(text: data.name ?? "", opacity: 1.0);
  }
}
