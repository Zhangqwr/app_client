import 'package:cs2go_app/pages/level_details/model/market_description.dart';
import 'package:openapi/openapi.dart';

/// 定义物品详情的数据接口
abstract class GoodsDetailData {
  /// 原始数据
  Object get originalData;

  /// app_id-assert_id
  String get appAsset;

  /// 物品名称
  String? get name;

  /// Steam分类名称
  String? get marketHashName;

  /// 道具类型
  String? get categoryType;

  /// 是否可以购买
  bool get isCanBuy;

  /// 是否有贴纸
  bool get hadSticker;

  /// 图案模板
  int? get paintSeed;

  /// 皮肤编号
  int? get paintIndex;

  /// 获取需要展示的物品图片
  String get showIconUrl;

  /// 磨损值
  double? get exteriorValue;

  /// 2D-检视图
  String? get view2d;

  /// 2D-检视图-正面
  String? get view2dPositive;

  /// 2D-检视图 - 反面
  String? get view2dOpposite;

  /// 检视链接
  String? get actionLink;

  /// 名称标签
  String? get nameFlag;

  /// 印花列表
  List<SteamInventorySticker> get stickerJson;

  /// 外观文本
  String? get exterior;

  /// 在架价格
  num? get price;

  /// 当前货币
  String get currencyLocal;

  String get currency;

  /// 在架价格
  int? get viewStatus;

  /// 物品所属人id
  int? get accountId;

  /// 用户昵称
  String? get userName;

  /// 用户头像
  String? get userAvatar;

  /// 是否是探员
  bool get isCharacter;

  /// 描述信息列表
  List<MarketDescription>? get descriptionsList;

  /// 款式
  String? get phaseName;
  
  /// 是否不是用户上架物品（针对dqf上架的物品）
  bool get isNotUserGoods;
}
