import 'package:cached_network_image/cached_network_image.dart';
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

  const NetImage({
    Key? key,
    this.url,
    this.corner = 0,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.placeholder,
    this.width,
    this.height,
  }) : super(key: key);

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      alignment: alignment,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(corner),
          image: placeholder != null
              ? DecorationImage(
                  image: placeholder!,
                  fit: fit,
                )
              : null),
    );
  }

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
          return _placeholder();
        },
        placeholder: (context, url) {
          return _placeholder();
        },
      );
    } else {
      return _placeholder();
    }
  }
}
