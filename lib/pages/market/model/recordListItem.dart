import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';

class RecordListItem {
  final statusEnum = ["无", "正在求购", "求购终止", "正在求购", "求购成功", "求购终止"];
  final statusColorEnum = [
    Colors.black,
    Colors.black,
    Colors.red,
    Colors.black,
    Colors.green,
    Colors.red
  ];

  // 创建时间 字符串
  String? createTime;

  // 物品封面
  String? itemIcon;

  // 物品名称
  String? itemName;

  // 单价
  double? unitPrice;

  // 状态
  int status = 0;

  // 总数
  int? totalNum;

  // 完成数量
  int? finishNum;

  String getStatusText() {
    return statusEnum[status];
  }

  Color getStatusColor() {
    return statusColorEnum[status];
  }

  RecordListItem();
}
