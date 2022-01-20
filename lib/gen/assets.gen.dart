/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// ignore_for_file: directives_ordering

import 'package:flutter/widgets.dart';

class $AssetImagesGen {
  const $AssetImagesGen();

  $AssetImagesHomeGen get home => const $AssetImagesHomeGen();
  $AssetImagesMyGen get my => const $AssetImagesMyGen();
}

class $AssetImagesHomeGen {
  const $AssetImagesHomeGen();

  AssetGenImage get catalogue =>
      const AssetGenImage('asset/images/home/catalogue.png');
  AssetGenImage get gift => const AssetGenImage('asset/images/home/gift.png');
  AssetGenImage get headPic =>
      const AssetGenImage('asset/images/home/head_pic.png');
  AssetGenImage get logoPic =>
      const AssetGenImage('asset/images/home/logo_pic.png');
  AssetGenImage get poundList =>
      const AssetGenImage('asset/images/home/poundList.png');
  AssetGenImage get recommend =>
      const AssetGenImage('asset/images/home/recommend.png');
  AssetGenImage get register =>
      const AssetGenImage('asset/images/home/register.png');
}

class $AssetImagesMyGen {
  const $AssetImagesMyGen();

  AssetGenImage get backgroundPic =>
      const AssetGenImage('asset/images/my/background_pic.png');
}

class Assets {
  Assets._();

  static const $AssetImagesGen images = $AssetImagesGen();
}

class AssetGenImage extends AssetImage {
  const AssetGenImage(String assetName) : super(assetName);

  Image image({
    Key? key,
    ImageFrameBuilder? frameBuilder,
    ImageLoadingBuilder? loadingBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? width,
    double? height,
    Color? color,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    FilterQuality filterQuality = FilterQuality.low,
  }) {
    return Image(
      key: key,
      image: this,
      frameBuilder: frameBuilder,
      loadingBuilder: loadingBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      width: width,
      height: height,
      color: color,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      filterQuality: filterQuality,
    );
  }

  String get path => assetName;
}
