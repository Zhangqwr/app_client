/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// ignore_for_file: directives_ordering,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetImagesGen {
  const $AssetImagesGen();

  $AssetImagesHomeGen get home => const $AssetImagesHomeGen();

  /// File path: asset/images/home_icon_default_business_avatar.png
  AssetGenImage get homeIconDefaultBusinessAvatar =>
      const AssetGenImage('asset/images/home_icon_default_business_avatar.png');

  $AssetImagesMyGen get my => const $AssetImagesMyGen();

  /// File path: asset/images/no_data.png
  AssetGenImage get noData => const AssetGenImage('asset/images/no_data.png');

  $AssetImagesTabGen get tab => const $AssetImagesTabGen();
}

class $AssetJsonGen {
  const $AssetJsonGen();

  /// File path: asset/json/goods_type.json
  String get goodsType => 'asset/json/goods_type.json';

  /// File path: asset/json/goods_type_second.json
  String get goodsTypeSecond => 'asset/json/goods_type_second.json';

  /// File path: asset/json/goods_type_third.json
  String get goodsTypeThird => 'asset/json/goods_type_third.json';

  /// File path: asset/json/market_filter_sections.json
  String get marketFilterSections => 'asset/json/market_filter_sections.json';

  /// File path: asset/json/market_home_filter.json
  String get marketHomeFilter => 'asset/json/market_home_filter.json';
}

class $AssetImagesHomeGen {
  const $AssetImagesHomeGen();

  /// File path: asset/images/home/add_icon.png
  AssetGenImage get addIcon =>
      const AssetGenImage('asset/images/home/add_icon.png');

  /// File path: asset/images/home/background_pic.png
  AssetGenImage get backgroundPic =>
      const AssetGenImage('asset/images/home/background_pic.png');

  /// File path: asset/images/home/close_icon.png
  AssetGenImage get closeIcon =>
      const AssetGenImage('asset/images/home/close_icon.png');

  /// File path: asset/images/home/code.png
  AssetGenImage get code => const AssetGenImage('asset/images/home/code.png');

  /// File path: asset/images/home/copy_01.png
  AssetGenImage get copy01 =>
      const AssetGenImage('asset/images/home/copy_01.png');

  /// File path: asset/images/home/head_pic.png
  AssetGenImage get headPic =>
      const AssetGenImage('asset/images/home/head_pic.png');

  /// File path: asset/images/home/logo_pic.png
  AssetGenImage get logoPic =>
      const AssetGenImage('asset/images/home/logo_pic.png');

  /// File path: asset/images/home/remove_icon.png
  AssetGenImage get removeIcon =>
      const AssetGenImage('asset/images/home/remove_icon.png');

  /// File path: asset/images/home/rescue_icon.png
  AssetGenImage get rescueIcon =>
      const AssetGenImage('asset/images/home/rescue_icon.png');

  /// File path: asset/images/home/safe.png
  AssetGenImage get safe => const AssetGenImage('asset/images/home/safe.png');

  /// File path: asset/images/home/scan.png
  AssetGenImage get scan => const AssetGenImage('asset/images/home/scan.png');

  /// File path: asset/images/home/short_message.png
  AssetGenImage get shortMessage =>
      const AssetGenImage('asset/images/home/short_message.png');

  /// File path: asset/images/home/token_icon.png
  AssetGenImage get tokenIcon =>
      const AssetGenImage('asset/images/home/token_icon.png');

  /// File path: asset/images/home/trade_icon.png
  AssetGenImage get tradeIcon =>
      const AssetGenImage('asset/images/home/trade_icon.png');

  /// File path: asset/images/home/transfer_icon.png
  AssetGenImage get transferIcon =>
      const AssetGenImage('asset/images/home/transfer_icon.png');

  /// File path: asset/images/home/warning_pic.png
  AssetGenImage get warningPic =>
      const AssetGenImage('asset/images/home/warning_pic.png');
}

class $AssetImagesMyGen {
  const $AssetImagesMyGen();

  /// File path: asset/images/my/background_pic.png
  AssetGenImage get backgroundPic =>
      const AssetGenImage('asset/images/my/background_pic.png');
}

class $AssetImagesTabGen {
  const $AssetImagesTabGen();

  /// File path: asset/images/tab/confirm.png
  AssetGenImage get confirm =>
      const AssetGenImage('asset/images/tab/confirm.png');

  /// File path: asset/images/tab/confirm_fill.png
  AssetGenImage get confirmFill =>
      const AssetGenImage('asset/images/tab/confirm_fill.png');

  /// File path: asset/images/tab/home.png
  AssetGenImage get home => const AssetGenImage('asset/images/tab/home.png');

  /// File path: asset/images/tab/home_fill.png
  AssetGenImage get homeFill =>
      const AssetGenImage('asset/images/tab/home_fill.png');

  /// File path: asset/images/tab/my.png
  AssetGenImage get my => const AssetGenImage('asset/images/tab/my.png');

  /// File path: asset/images/tab/my_fill.png
  AssetGenImage get myFill =>
      const AssetGenImage('asset/images/tab/my_fill.png');
}

class Assets {
  Assets._();

  static const $AssetImagesGen images = $AssetImagesGen();
  static const $AssetJsonGen json = $AssetJsonGen();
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
