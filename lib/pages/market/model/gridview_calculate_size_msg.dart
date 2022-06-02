import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

/*
计算固定Gridview尺寸所使用到的相关属性
*/

class GridViewCalculateSizeMsg extends Object {
  // 交叉轴条目个数
  int crossAxisCount;

  //主轴间距
  double mainAxisSpacing;

  //交叉轴间距
  double crossAxisSpacing;

  // 宽高比(后续可能被修改)
  double childAspectRatio;

  EdgeInsets padding;

  /// 用于商城快捷跳转入口使用（图片1:1，底部放一个固定高度的名称，最后计算生成一个真实的宽高比）
  double titleHeight = 12;

  /// 图片宽高比
  double iconAspectRatio = 28 / 44;

  /// 图片文字间距
  double contentSpace = 16.customFit;

  // 构造函数
  GridViewCalculateSizeMsg(this.crossAxisCount, this.mainAxisSpacing,
      this.crossAxisSpacing, this.childAspectRatio, this.padding);
}
