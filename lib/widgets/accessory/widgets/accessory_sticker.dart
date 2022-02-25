import 'package:flutter/cupertino.dart';

import '../../net_image.dart';

abstract class AccessoryStickerData {
  /// 需要显示的图片
  String get url;

  /// 图片底部名称
  String get name;
}

/// 贴纸组件
class AccessorySticker extends StatelessWidget {
  /// 是否显示贴纸名称
  final bool enableName;

  /// 两个贴纸之间的距离
  final double spacing;
  final List<AccessoryStickerData> urls;

  const AccessorySticker(
      {Key? key, required this.urls, this.enableName = true, this.spacing = 4})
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
    return Row(children: children);
  }

  Widget _buildItem(AccessoryStickerData data) {
    List<Widget> children = [];
    children.add(
      NetImage(
        height: 12,
        width: 12,
        fit: BoxFit.contain,
        url: data.url,
      ),
    );
    if (enableName) {
      children.add(SizedBox(
        height: 10,
      ));
      children.add(
        Text(
          data.name,
          style: TextStyle(fontSize: 8),
        ),
      );
    }
    return Column(
      children: children,
    );
  }
}
