import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class ModifyPriceStockDate {
  /// 封面数据
  AccessoryCoverData get coverData;

  /// 名称
  String get name;

  /// 售价
  double get price;
}

/// 用于显示修改价格的饰品
class ModifyPriceStock extends StatelessWidget with AccessoryBuilder {
  final ModifyPriceStockDate data;
  ModifyPriceStock({Key? key, required this.data}) : super(key: key);

  final TextEditingController _desController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(Dimens.gap_dp15),
      child: Column(
        children: [
          /// 图片
          Container(
            height: 75,
            child: Row(
              children: [
                Flexible(
                  flex: 1,
                  child: AccessoryCover(
                    data: data.coverData,
                    enabledMarkers: [],
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Flexible(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildNameText(text: data.name),
                      buildBoldPriceText(text: '333.0'),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// 磨损、印花
          Row(
            children: [
              Flexible(
                flex: 3,
                child: AccessoryAbrasion(
                  value: 0.3,
                  enableText: true,
                ),
              ),
              Flexible(
                child: Container(),
              ),
              AccessorySticker(
                urls: [
                  AccessoryStickerDataMock(),
                  AccessoryStickerDataMock(),
                  AccessoryStickerDataMock(),
                  AccessoryStickerDataMock(),
                ],
              )
            ],
          ),

          /// 描述
          TextField(
            decoration: InputDecoration(
              hintText: '添加描述',
            ),
            onChanged: (value) {},
          ),

          /// 价格
          TextField(
            decoration: InputDecoration(hintText: '请输入价格'),
            textAlign: TextAlign.center,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ),
        ],
      ),
    );
  }
}
