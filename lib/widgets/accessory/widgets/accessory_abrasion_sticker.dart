import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

// 磨损度和印花组件（磨损度在左，印花在右，两个值都无效则会整个组件隐藏）
class AccessoryAbrasionSticker extends StatefulWidget {
  const AccessoryAbrasionSticker({
    Key? key,
    this.exteriorValue,
    this.stickerJson,
    this.enableWear = true,
    this.phaseValue,
    this.phaseColor,
  }) : super(key: key);

  // 磨损值
  final num? exteriorValue;

  /// 款式内容
  final String? phaseValue;

  /// 款式颜色(不带#号：ff0000）
  final String? phaseColor;

  // 印花列表
  final List<SteamInventorySticker>? stickerJson;

  /// 是否显示贴纸名称
  final bool enableWear;

  @override
  _AccessoryAbrasionStickerState createState() =>
      _AccessoryAbrasionStickerState();
}

class _AccessoryAbrasionStickerState extends State<AccessoryAbrasionSticker> {
  @override
  Widget build(BuildContext context) {
    List<Widget> additionalWidgets = [];

    // 展示贴纸
    final stickerJson = widget.stickerJson;
    bool showSticker = stickerJson != null && stickerJson.isNotEmpty;
    // 展示磨损度
    bool showExteriorView =
        widget.exteriorValue != null && widget.exteriorValue! > 0;

    // 需要展示贴纸
    if (showSticker) {
      additionalWidgets.add(AccessorySticker(
        urls: stickerJson,
        enableWear: widget.enableWear,
        spacing: 6,
        stickerSize: Size(22, 22),
      ));
    }

    // 需要展示磨损度
    if (showExteriorView) {
      additionalWidgets.insert(
          0,
          SizedBox(
              width: duSetWidth(340),
              child: AccessoryAbrasion(
                value: widget.exteriorValue!.toDouble(),
                enableText: true,
                phaseValue: widget.phaseValue,
                phaseColor: widget.phaseColor,
              )));
    } else {
      if (showSticker) {
        additionalWidgets.insert(0, Container());
      }
    }

    return Visibility(
        visible: additionalWidgets.isNotEmpty,
        child: Column(
          children: [
            Gaps.vGap7,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: additionalWidgets,
            ),
          ],
        ));
  }
}
