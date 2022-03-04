import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/cupertino.dart';

import 'accessory.dart';

/// 磨损进度组件
class AccessoryAbrasion extends StatelessWidget with AccessoryBuilder {
  /// 内边间距
  final EdgeInsets padding;

  /// 是否显示磨损文字描述
  final bool enableText;

  /// 磨损文字和进度之间的间距。在[enableText]为true时有效
  final double spacing;

  /// 磨损进度
  final double value;

  const AccessoryAbrasion({
    Key? key,
    required this.value,
    this.enableText = false,
    this.padding = EdgeInsets.zero,
    this.spacing = 2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> backLayerChildren = [];

    /// 磨损描述字符
    if (enableText) {
      backLayerChildren
          .add(buildAbrasionText(text: '磨损：' + value.toStringAsFixed(11)));
      backLayerChildren.add(
        SizedBox(
          height: spacing,
        ),
      );
    }
    backLayerChildren.add(
      SizedBox(
        height: 4,
      ),
    );
    backLayerChildren.add(
      Container(
        height: 4,
        decoration: new BoxDecoration(
          borderRadius: new BorderRadius.all(Radius.circular(8)),
          image: new DecorationImage(
            image: new ExactAssetImage(Assets.images.wearProgressBar.path),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
    return Padding(
      padding: padding,
      child: Stack(
        children: [
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: backLayerChildren,
            ),
          ),

          /// Positioned用于辅助Align进行定位
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 4,
            child: Align(
              alignment: FractionalOffset(value, 1),
              child: Container(
                width: 1,
                height: 1,
                child: OverflowBox(
                  maxWidth: 100,
                  maxHeight: 100,
                  child: IconFont(
                    IconNames.icon_sanjiaoxing,
                    color: "#666666",
                    size: 4,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
