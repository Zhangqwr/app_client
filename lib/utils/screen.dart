import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/*
  ScreenUtil.pixelRatio       //设备的像素密度
    ScreenUtil.screenWidth      //设备宽度
    ScreenUtil.screenHeight     //设备高度
    ScreenUtil.bottomBarHeight  //底部安全区距离，适用于全面屏下面有按键的
    ScreenUtil.statusBarHeight  //状态栏高度 刘海屏会更高  单位px
    ScreenUtil.textScaleFactor //系统字体缩放比例
    
    ScreenUtil().scaleWidth  // 实际宽度的dp与设计稿px的比例
    ScreenUtil().scaleHeight // 实际高度的dp与设计稿px的比例
*/

///根据宽度或高度中的较小值进行适配
double duSetRadiusSize(double size) {
  return size.r;
}

/// 根据屏幕宽度适配尺寸（相对设计图的宽度）
double duSetWidth(double width) {
  return width.w;
}

/// 根据屏幕高度适配尺寸（相对设计图的宽度）
double duSetHeight(double height) {
  return height.h;
}

/// 根据设计稿适配字体大小
double duSetFontSize(double fontSize) {
  return fontSize.sp;
}

/// 顶部Padding（iPhone刘海屏_44）
double duPaddingTop(BuildContext context) {
  return MediaQuery.of(context).padding.top;
}

/// 底部Padding（iPhone刘海屏_34）
double duPaddingBottom(BuildContext context) {
  return MediaQuery.of(context).padding.bottom;
}

/// 获取导航栏高度
double navBarHeight(BuildContext context) {
  // 获取自定义主题中的配置
  final customHeight = Theme.of(context).appBarTheme.toolbarHeight;
  if (customHeight != null) {
    return customHeight;
  } else {
    return kToolbarHeight;
  }
}

extension CustomSizeExtension on num {
  /// 自定义适配，根据屏幕尺寸进行缩放适配（以宽高最小比例为标准）
  double get customFit => ScreenUtil().radius(this);
}
