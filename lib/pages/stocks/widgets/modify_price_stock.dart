import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:built_collection/built_collection.dart';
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
}

/// 用于显示修改价格的饰品
class ModifyPriceStock extends StatelessWidget with AccessoryBuilder {
  ModifyPriceStock({
    Key? key,
    required this.data,
    this.enableComment = true,
  }) : super(key: key);
  final ModifyPriceStockDate data;
  final bool enableComment;
  late final _commentController = TextEditingController(
    text: data.comment ?? '',
  );
  late final _offerController = TextEditingController(
    text: data.offer?.toString() ?? '',
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(Dimens.gap_dp15),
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
                      RichText(
                        text: TextSpan(
                          children:
                              ('参考价：{￥${data.price}}').toRichTextChildren(),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花
          Row(
            children: [
              const Flexible(
                flex: 3,
                child: AccessoryAbrasion(
                  value: 0.3,
                  enableText: true,
                ),
              ),
              Flexible(
                child: Container(),
              ),
              const AccessorySticker(
                urls: [],
              )
            ],
          ),

          SizedBox(height: enableComment ? Dimens.gap_dp8 : 0),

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
          const SizedBox(height: Dimens.gap_dp8),

          /// 价格
          _buildGreyContainer(
            TextField(
              decoration: const InputDecoration(
                hintText: '请输入价格',
                hintStyle: TextStyle(fontSize: 13),
                border: InputBorder.none,
              ),
              style: const TextStyle(fontSize: 13, color: AppColors.primaryYellow),
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                    RegExp(r'((^[1-9](\d+)?)|(^[0]{1}))\.{0,1}\d{0,2}')),
              ],
              controller: _offerController,
              onChanged: (value) {
                try {
                  data.offer = double.parse(value);
                } catch (e) {
                  print(e);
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
        padding: const EdgeInsets.symmetric(horizontal: Dimens.gap_dp8),
        child: child,
      ),
    );
  }
}
