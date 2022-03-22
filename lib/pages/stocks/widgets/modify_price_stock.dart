import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/regs.dart';
import 'package:cs2go_app/utils/text_field/range_text_input_formatter.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

abstract class ModifyPriceStockDate {
  /// 封面数据
  AccessoryCoverData get coverData;

  /// 唯一标识
  int? get id;

  /// 标识物品来源
  int? get appId;

  /// 物品标识id
  int get assetId;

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
            height: 75,
            child: Row(
              children: [
                Flexible(
                  flex: 1,
                  child: AccessoryCover(
                    data: data.coverData,
                    enabledMarkers: const [],
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Flexible(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildNameText(text: data.name ?? ""),
                      RichTextBuilder.build('参考价：{￥${data.price}}'),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花
          if (data.abrasion > 0 || data.stickers != null)
            Row(
              children: [
                if (data.abrasion > 0)
                  Flexible(
                    flex: 3,
                    child: AccessoryAbrasion(
                      value: data.abrasion,
                      enableText: true,
                    ),
                  ),
                Flexible(
                  child: Container(),
                ),
                if (data.stickers != null)
                  AccessorySticker(
                    urls: data.stickers ?? [],
                  )
              ],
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

          /// 价格
          _buildGreyContainer(
            TextField(
              decoration: const InputDecoration(
                hintText: '请输入价格',
                hintStyle: TextStyle(fontSize: 13),
                border: InputBorder.none,
              ),
              style:
                  const TextStyle(fontSize: 13, color: AppColors.primaryYellow),
              textAlign: TextAlign.center,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),

              /// TODO: 中间状态无法校验（输入 0.0 后停止输入，直接失去焦点），需要在失去焦点再次校验
              inputFormatters: [
                RangeTextInputFormatter(from: "0.02", to: "100"),
                FilteringTextInputFormatter.allow(Regs.price),
              ],
              controller: _priceController,
              onChanged: (value) {
                try {
                  data.offer = double.parse(value);
                } catch (e) {
                  Flog(e);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreyContainer(Widget child) {
    return Container(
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
