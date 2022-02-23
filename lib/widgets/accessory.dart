import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:flutter/material.dart';

import 'net_image.dart';

abstract class AccessoryCoverData {
  /// 封面
  String get cover;

  /// 类别文字，颜色需要具体计算得知
  String? get qualityStr;

  /// 磨损文字
  String? get abrasionText;

  /// 品质文字
  String? get rarityStr;
}

/// 标记种类
enum AccessoryCoverMarker {
  qualityStr, // 类别文字
  rarity, // 品质颜色
  abrasion // 磨损度文字
}

/// 饰品封面组件
class AccessoryCover extends StatelessWidget {
  /// 需要的基本数据
  final AccessoryCoverData data;

  /// 允许的marker列表
  final List<AccessoryCoverMarker> enabledMarkers;
  final BorderRadius? borderRadius;

  const AccessoryCover({
    Key? key,
    required this.data,
    this.enabledMarkers = AccessoryCoverMarker.values,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [buildImage()];

    /// icon和边界的距离
    double markerPadding = 6;
    double markerSize = 18;

    /// 左上角标志 st或纪念品
    // Widget? topLeftMarker = null;
    // if ((data.isStatTrak ?? false) &&
    //     enabledMarkers.contains(AccessoryCoverMarker.statTrak)) {
    //   topLeftMarker = Image(
    //     image: Assets.images.home.st,
    //     width: markerSize,
    //     height: markerSize,
    //   );
    // } else if ((data.isKeepsake ?? false) &&
    //     enabledMarkers.contains(AccessoryCoverMarker.keepsake)) {
    //   topLeftMarker = Image(
    //     image: Assets.images.home.keepsake,
    //     width: markerSize,
    //     height: markerSize,
    //   );
    // }
    // if (topLeftMarker != null) {
    //   children.add(
    //     Positioned(
    //       child: topLeftMarker,
    //       top: markerPadding,
    //       left: markerPadding,
    //     ),
    //   );
    // }

    /// 右上角质量标志
    if (enabledMarkers.contains(AccessoryCoverMarker.rarity)) {
      final rarityColor = showRarityStrColor(data.rarityStr);
      if (data.rarityStr != null && rarityColor != null) {
        children.add(
          Positioned(
            child: IconFont(
              IconNames.icon_quality,
              color: rarityColor,
              size: 13,
            ),
            top: 1,
            right: 1,
          ),
        );
      }
    }

    /// 左下角磨损度
    // if (enabledMarkers.contains(AccessoryCoverMarker.abrasion) && data.abrasionText != null) {
    //   children.add(
    //     Positioned(
    //       left: markerPadding,
    //       bottom: markerPadding,
    //       child: Container(
    //         padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
    //         decoration: BoxDecoration(
    //           borderRadius: BorderRadius.all(Radius.circular(20)),
    //           color: Colours.ADColor(data.abrasionColor ?? ''),
    //         ),
    //         child: Text(
    //           data.abrasionText ?? '',
    //           style: TextStyle(color: Colors.white, fontSize: 8.5),
    //         ),
    //       ),
    //     ),
    //   );
    // }

    // 添加物品磨损度、纪念品等属性
    final abrasionBorderRadius = BorderRadius.only(
        topLeft: Radius.circular(7),
        topRight: Radius.circular(1),
        bottomLeft: Radius.circular(7),
        bottomRight: Radius.circular(7));
    final qualityStr = showQualityStr();
    final qualityStrColor = showCategoryStrColor(qualityStr);
    children.add(Positioned(
      left: markerPadding,
      right: markerPadding,
      bottom: markerPadding,
      child: Container(
        child: Row(
          children: [
            Flexible(
              child: ClipRRect(
                borderRadius: abrasionBorderRadius,
                child: Container(
                  color: Colours.ADColor("#000000", alpha: 0.5),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 左边展示的磨损度
                      if (enabledMarkers
                              .contains(AccessoryCoverMarker.abrasion) &&
                          data.abrasionText != null)
                        ClipRRect(
                          borderRadius: abrasionBorderRadius,
                          child: Container(
                            color: showAbrasionStrColor(data.abrasionText),
                            padding: EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            child: Text(
                              "${data.abrasionText}",
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  TextStyle(color: Colors.white, fontSize: 8),
                            ),
                          ),
                        ),
                      // 右边展示的类别
                      if (qualityStr != null)
                        Flexible(
                            child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                          child: Text(
                            "${qualityStr}",
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style:
                                TextStyle(color: qualityStrColor, fontSize: 8),
                          ),
                        )),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    ));

    return AspectRatio(
      aspectRatio: 16.0 / 9.0,
      child: Stack(
        children: children,
      ),
    );
  }

  // 获取要展示的类别文字
  String? showQualityStr() {
    // 普通不展示
    if (data.qualityStr != null && data.qualityStr != '普通') {
      return data.qualityStr;
    }
    return null;
  }

  buildImage() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        image: DecorationImage(
          image: new ExactAssetImage(Assets.images.accessoryBg.path),
          fit: BoxFit.cover,
        ),
      ),
      child: NetImage(
        fit: BoxFit.cover,
        url: data.cover,
      ),
    );
  }
}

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

/// 饰品相关的各个小组件
mixin AccessoryBuilder {
  /// 磨损度描述
  buildAbrasionText({required String text}) {
    return Text(
      text,
      style: TextStyle(fontSize: 8, color: AppColors.disabledBtnText),
    );
  }

  /// 名称
  buildNameText({required String text}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Color(0xFF14191E),
        fontSize: 12.0,
        height: 2.0,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// 粗体价格
  buildBoldPriceText({required String text}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Color(0xFF14191E),
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class AccessoryCoverDataMock implements AccessoryCoverData {
  @override
  String? get rarityStr => '保密';

  @override
  String? get abrasionText => '建议丢弃';

  @override
  String get cover =>
      'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png';

  @override
  String? get qualityStr => '测试纪念品';
}

class AccessoryStickerDataMock implements AccessoryStickerData {
  @override
  String get name => '贴纸';

  @override
  String get url =>
      'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png';
}

class SteamStockMock implements SteamStockData, ModifyPriceStockDate {
  @override
  double get abrasion => 0.33;

  @override
  AccessoryCoverData get coverData => AccessoryCoverDataMock();

  @override
  String get name => 'AK那个47AK那个47AK那个47AK那个47AK那个47AK那个47';

  @override
  double? offer;

  @override
  double get price => 3.33;

  @override
  String? comment;

  @override
  int get appId => throw UnimplementedError();

  @override
  String get assetId => throw UnimplementedError();

  @override
  bool get selling => true;

  @override
  List<AccessoryStickerData> get stickers => [];

  @override
  int get id => 100;

  @override
  String? get cd => null;
}

class AccessoryWidgetsPage extends StatelessWidget with AccessoryBuilder {
  const AccessoryWidgetsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.disabledBtnText,
      appBar: AppBar(
        title: Text('饰品卡片小组件'),
      ),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          SteamStock(
            data: SteamStockMock(),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Flexible(
                child: SteamStock(
                  data: SteamStockMock(),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Flexible(
                child: SteamStock(
                  data: SteamStockMock(),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          ModifyPriceStock(
            data: SteamStockMock(),
          ),
        ],
      ),
    );
  }
}
