import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

// 磨损度和印花组件（磨损度在左，印花在右，两个值都无效则会整个组件隐藏）
class AccessoryAbrasionSticker extends StatefulWidget {
  const AccessoryAbrasionSticker(
      {Key? key, this.exteriorValue, this.stickerJson})
      : super(key: key);

  // 磨损值
  final double? exteriorValue;

  // 印花列表
  final List<SteamInventorySticker>? stickerJson;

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
    bool showExteriorView = widget.exteriorValue != null;

    // 需要展示贴纸
    if (showSticker) {
      additionalWidgets.add(Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: stickerJson.map((sticker) {
          return Padding(
            padding: const EdgeInsets.only(left: 6),
            child: Column(
              children: [
                Text(
                  '${sticker.wear ?? 0}%',
                  style: const TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 10,
                  ),
                ),
                NetImage(
                  url: sticker.img ?? '',
                  height: 18,
                ),
              ],
            ),
          );
        }).toList(),
      ));
    }

    // 需要展示磨损度
    if (showExteriorView) {
      additionalWidgets.insert(
          0,
          SizedBox(
              width: duSetWidth(340),
              child: AccessoryAbrasion(
                value: widget.exteriorValue ?? 0,
                enableText: true,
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
            Gaps.vGap10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: additionalWidgets,
            ),
          ],
        ));
  }
}
