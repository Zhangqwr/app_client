import 'package:cs2go_app/constants/dimens.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

import '../../net_image.dart';

/// 贴纸组件
class AccessorySticker extends StatelessWidget {
  /// 是否显示贴纸名称
  final bool enableWear;

  /// 两个贴纸之间的距离
  final double spacing;

  final Size? stickerSize;

  /// 显示数据
  final List<SteamInventorySticker> urls;

  const AccessorySticker(
      {Key? key,
      required this.urls,
      this.enableWear = true,
      this.spacing = 4,
      this.stickerSize})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = urls.map(_buildItem).toList();
    List<Widget> children = [];
    for (int i = 0; i < items.length; ++i) {
      children.add(items[i]);
      if (i != items.length - 1) {
        children.add(SizedBox(
          width: spacing,
        ));
      }
    }
    return Row(
      children: children,
      mainAxisAlignment: MainAxisAlignment.end,
    );
  }

  Widget _buildItem(SteamInventorySticker data) {
    final imgSize = stickerSize ?? Size(16, 16);
    List<Widget> children = [];
    if (enableWear) {
      children.add(const SizedBox(
        height: Dimens.gap4,
      ));
      children.add(
        Text(
          data.wear != null ? '${data.wear}%' : '',
          style: const TextStyle(fontSize: 8),
        ),
      );
    }
    children.add(
      NetImage(
        height: imgSize.width,
        width: imgSize.height,
        fit: BoxFit.contain,
        url: data.img,
      ),
    );
    return Column(
      children: children,
      mainAxisAlignment: MainAxisAlignment.center,
    );
  }
}
