import 'package:cached_network_image/cached_network_image.dart';
import 'package:cs2go_app/constants/app_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NetImage extends CachedNetworkImage {
  NetImage(
      {Key? key,
      @required String? url,
      final double corner = 0,
      final BoxFit fit = BoxFit.contain,
      final Alignment alignment = Alignment.center,
      final AssetImage? placeholder,
      final double? width,
      final double? height,
      final double fontSize = 23})
      : super(
          key: key,
          alignment: alignment,
          fit: fit,
          width: width,
          height: height,
          imageUrl: (url != null && url.isNotEmpty && url != 'null')
              ? url
              : AppConfig.defaultImage,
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
            return placeholder == null
                ? Container()
                : Image(image: placeholder);
          },
          placeholder: (context, url) {
            return placeholder == null
                ? Container()
                : Image(image: placeholder);
          },
        );
}
