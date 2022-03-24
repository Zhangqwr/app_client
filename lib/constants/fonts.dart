import 'dart:ui';

///TextStyle
///
///  alpha标准透明度（注意下面是透明度）
///
///  100%   --   00
///  90%   --   1A
///  80%   --   33
///  70%   --   4D
///  60%   --   66
///  50%   --   80
///  40%   --   99
///  30%   --   B3
///  20%   --   CC
///  10%   --   E6
///  0%   --   FF
///命名规则：  t-字体大小-颜色-权重-A-不透明度（整形1代表0.1）

const FontWeight fontWeightLight = FontWeight.w300; // 细体
const FontWeight fontWeightRegular = FontWeight.w400; // 常规体
const FontWeight fontWeightMedium = FontWeight.w600; // 中黑
const FontWeight fontWeightSemiBold = FontWeight.w600; // 中粗
const FontWeight fontWeightBold = FontWeight.w700; // 系统bold
const double textHeight = 1.1;

// 自定义数字字体（黑体）
const String fontFamilyNumberBlack = 'DINBlack';
// 自定义数字字体（中等）
const String fontFamilyNumberMedium = 'DINMedium';
