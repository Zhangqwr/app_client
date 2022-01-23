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

  // 宽高比
  double childAspectRatio;

  EdgeInsets padding;

  // 构造函数
  GridViewCalculateSizeMsg(this.crossAxisCount, this.mainAxisSpacing,
      this.crossAxisSpacing, this.childAspectRatio, this.padding);
}