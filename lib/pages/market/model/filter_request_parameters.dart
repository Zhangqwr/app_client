/*
网络请求时物品列表筛选项参数
 */
class FilterRequestParameter {
  // 请求我自己的物品
  bool? filterMine;

  // int | 排序方式 null/0:默认 1：价格升序 2:价格降序 3：折扣最大 4：折扣最小
  int? orderBy;

  // int | 最低价
  int? minPrice;

  // int | 最高价
  int? maxPrice;

  // String | 武器类型：手枪、匕首、步枪等
  String? type;

  // String | 武器类型（二级）：刺刀、蝴蝶刀、沙漠之鹰、运动手套等
  String? weapon;

  // String | 类别：普通、纪念品、StatTrak™等
  String? quality;

  // String | 外观：崭新出厂，略有磨损等（多选用,隔开）
  String? exterior;

  // String | 武器品质：违禁、隐秘、保密、受限等（多选用,隔开）
  String? rarity;

  // String | 颜色：红、蓝、绿等
  String? color;

  // String | 搜索关键字
  String? keyword;

  String? itemSet;

  FilterRequestParameter();
}
