import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import '../../net_image.dart';

/// 只显示图片，可以配置边框、显示比例
class AccessoryImage extends StatelessWidget {
  static BorderRadius get defaultBorderRadius {
    return const BorderRadius.all(Radius.circular(4));
  }

  const AccessoryImage(
      {Key? key, this.borderRadius, required this.url, this.aspectRatio})
      : super(key: key);
  final BorderRadius? borderRadius;
  final String url;
  final double? aspectRatio;
  @override
  Widget build(BuildContext context) {
    final content = Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        image: DecorationImage(
          image: ExactAssetImage(Assets.images.accessoryBg.path),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: AspectRatio(
          aspectRatio: 85 / 82, // 图片呈现比例，在图像框里边自适应
          child: NetImage(
            fit: BoxFit.contain,
            url: url,
            placeholder:
                Assets.images.placeholder.placeholderOrnaments.toImageProvider,
          ),
        ),
      ),
    );

    if (aspectRatio == null) {
      return content;
    }
    return AspectRatio(
      aspectRatio: aspectRatio!,
      child: content,
    );
  }
}
