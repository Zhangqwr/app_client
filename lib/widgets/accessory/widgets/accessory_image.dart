import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:flutter/material.dart';

import '../../net_image.dart';

/// 只显示图片，可以配置边框、显示比例
class AccessoryImage extends StatelessWidget {
  static BorderRadius get defaultBorderRadius {
    return const BorderRadius.all(Radius.circular(4));
  }

  const AccessoryImage(
      {Key? key,
      this.borderRadius,
      required this.url,
      this.view2dPositive,
      this.aspectRatio,
      this.appId})
      : super(key: key);
  final int? appId; // Steam 游戏id，用于适配对应的卡片样式
  final BorderRadius? borderRadius;
  final String url;
  final String? view2dPositive;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        image: DecorationImage(
          image: view2dPositive != null
              ? ExactAssetImage(Assets.images.view2dPositiveBg.path)
              : ExactAssetImage(Assets.images.accessoryBg.path),
          fit: BoxFit.cover,
        ),
      ),
      child: buildCover(),
    );

    if (aspectRatio == null) {
      return content;
    }
    return AspectRatio(
      aspectRatio: aspectRatio!,
      child: content,
    );
  }

  Widget buildCover() {
    if (appId == gameDOTA2.id) {
      return Center(
        child: FractionallySizedBox(
          heightFactor: 1.03,
          widthFactor: 1.03,
          child: NetImage(
            fit: BoxFit.contain,
            url: view2dPositive != null ? view2dPositive : url,
            placeholder:
                Assets.images.placeholder.placeholderOrnaments.toImageProvider,
          ),
        ),
      );
    }
    return Center(
      child: FractionallySizedBox(
        heightFactor: 0.8,
        widthFactor: 0.9,
        child: NetImage(
          fit: BoxFit.contain,
          url: view2dPositive != null ? view2dPositive : url,
          placeholder:
              Assets.images.placeholder.placeholderOrnaments.toImageProvider,
        ),
      ),
    );
  }
}
