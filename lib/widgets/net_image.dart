import 'package:cached_network_image/cached_network_image.dart';
import 'package:cs2go_app/constants/app_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// 图片加载
class NetImage extends StatelessWidget {
  final String? url;
  final double corner;
  final BoxFit fit;
  final Alignment alignment;
  final AssetImage? placeholder;
  final double? width;
  final double? height;
  final double fontSize;

  const NetImage(
      {Key? key,
      this.url,
      this.corner = 0,
      this.fit = BoxFit.contain,
      this.alignment = Alignment.center,
      this.placeholder,
      this.width,
      this.height,
      this.fontSize = 23})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    /// 图片链接有效
    final imageEffective = url != null && url!.isNotEmpty && url != 'null';
    if (imageEffective) {
      return CachedNetworkImage(
        key: key,
        alignment: alignment,
        fit: fit,
        width: width,
        height: height,
        imageUrl: url ?? '',
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(corner),
            image: DecorationImage(
              image: imageProvider,
              fit: fit,
            ),
          ),
        ),
        errorWidget: (context, url, error) {
          return placeholder == null ? Container() : Image(image: placeholder!);
        },
        placeholder: (context, url) {
          return placeholder == null ? Container() : Image(image: placeholder!);
        },
      );
    } else {
      if (placeholder != null) {
        return Image(
          image: placeholder!,
          width: width,
          height: height,
        );
      } else {
        return SizedBox(
          width: width,
          height: height,
        );
      }
    }
  }
}
