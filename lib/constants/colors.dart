import 'package:flutter/material.dart';

///  alpha标准透明度（注意下面是透明度）
///
///  100%   --   00   // 全透明
///  90%   --   1A
///  85%   --   26
///  80%   --   33
///  70%   --   4D
///  60%   --   66
///  50%   --   80
///  40%   --   99
///  30%   --   B3
///  20%   --   CC
///  15%   --   D9
///  10%   --   E6
///  0%   --   FF
/// 常用颜色常量
class AppColors {
  // 品牌色
  /// 主体黄色
  static const Color primaryYellow = Color(0xFFFF6B10);

  /// 主体黄色的背景(比主题黄色浅一点)
  static const Color primaryYellowBg = Color(0xFFFFE9DB);

  /// 主体黄色(辅助色，用于渐变背景)
  static const Color primaryAuxiliaryYellow = Color(0xFFFD9A30);

  /// 主体背景色
  static const Color mainBackground = Color(0xFFF6F7FA);

  /// 主体内容背景色
  static const Color mainContentBackground = Color(0xFFFFFFFF);

  /// 深色背景
  static const Color darkBackground = Color(0xFF2B2C3B);

  /// 深色背景
  static const Color grayBackground = Color(0xFFF1F2F2);

  /// 深色背景
  static const Color textFieldBackground = Color(0xFFF3F4F4);

  // 辅助色
  /// 警示红色
  static const Color alarmRed = Color(0xFFF43040);

  /// 代表顺利绿色
  static const Color okGreen = Color(0xFF30AF50);

  /// 代表顺利绿色的字符串（用于iconfont）
  static const String okGreenStr = "#50CAA4";

  /// 深一点的灰色
  static const Color grayDark = Color(0xFFF6F7FA);

  /// 浅一点的灰色
  static const Color grayLight = Color(0xFFFBFBFC);

  /// 统一的不可用颜色
  static const Color disableColor = Color(0xffEDEDED);

  // 文字颜色
  /// 标题
  static const Color color000 = Color(0xFF000000);

  /// 正文
  static const Color color333 = Color(0xFF333333);

  /// 辅文
  static const Color color666 = Color(0xFF666666);

  /// 标签
  static const Color color999 = Color(0xFF999999);

  /// 白色
  static const Color colorFFF = Color(0xFFFFFFFF);

  /// 灰色
  static const Color colorABAB = Color(0xFFABABAB);

  /// 背景色（F5）
  static const Color colorF5 = Color(0xFFF5F5F5);

  /// 背景色（F8）
  static const Color colorF8 = Color(0xFFF8F8F8);

  /// 背景色（E7）
  static const Color colorE7 = Color(0xFFE7E7E7);

  static const Color appBackground = Color(0xFFF3F3F5);
  static const Color barBackground = Color(0xFFFFFFFF);
  static const Color selectedText = Color(0xFF060707);
  static const Color unselectedText = Color(0xFF858585);

  /// 设置相关
  static const Color settingArrow = Color(0xFF696B8C);
  static const Color settingCardBackground = Color(0xFF3A517E);
  static const Color settingBackground = Color(0xFF303245);

  static const Color disabledBtn = Color(0xFF646470);
  static const Color disabledBtnText = Color(0xFF92929B);
  static const Color linkText = Color(0xFF626780);
  static const Color subtitleText = Color(0xFF8486A5);

  static const Color goldText = Color(0xFFF5D243);

  static const Color divider = Color(0xFFDCDCDC);
  static const Color settingDivider = Color(0x26000000);

  /// 主文本 灰色
  static const Color primaryText = Color.fromARGB(255, 45, 45, 47);

  /// 第二种控件-背景色 淡灰色
  static const Color secondaryElement = Color.fromARGB(255, 246, 246, 246);

  /// 灰色块
  static const Color greyBlock = Color(0xFFF3F4F6);

  /// 文本灰
  static const Color textGrey = Color(0xFF8F8F8F);

  static const Color darkText = Color(0xFFB8B8B8);

  static const Color darkerText = Color(0xFF8B8B8B);

  /// 文本灰色
  static const Color grayText = Color(0xFF64696E);

  // 交易报价背景色
  static const Color transactionBackground = Color(0xFF2C2E42);

  static const Color orange = Color(0xFFFF8547);

  // 分隔线
  static const Color dividingLine = Color(0xFF3E4058);

  // 浅灰色分割线
  static const Color dividingGrayLine = Color(0xFFE5E5E5);

  static const Color tradingSplit = Color(0xFF212234);

  static const Color listingSplit = Color(0xFFF2F4F4);

  // input
  static const Color inputPlaceholderColor = Color(0xFFC6C6C6);

  static const Color inputIconColor = Color(0xFFFFBB34);

  static const Color titleTitleBold = Color(0xFF999999);

  // 武器品质颜色
  static const Color qualityColor = Color(0xFFEFAD4D);

  //登录下划线颜色
  static const Color loginInputBorderColor = Color(0xFFEEEEEE);

  //登录禁用文字颜色
  static const Color loginTextDisableColor = Color(0xffBEBEBE);

  /// 颜色创建方法
  /// - [colorString] 颜色值
  /// - [alpha] 透明度(默认1，0-1)
  ///
  /// 可以输入多种格式的颜色代码，如: 0x000000,0xff000000,#000000
  static Color fromHex(String colorString, {double alpha = 1.0}) {
    // if (colorString.startsWith('0x')) {
    //   final string = colorString.replaceAll('0x', colorString);
    // } else if (colorString.startsWith('#')) {
    //   final string = colorString.replaceAll('#', colorString);
    // } else {
    //   AssertionError('颜色格式不支持，请使用0x或#开头，后跟8或6位十六进制');
    //   return Colors.white;
    // }
    String colorStr = colorString;
    // colorString未带0xff前缀并且长度为6
    if (!colorStr.startsWith('0xff') && colorStr.length == 6) {
      colorStr = '0xff$colorStr';
    }
    // colorString为8位，如0x000000
    if (colorStr.startsWith('0x') && colorStr.length == 8) {
      colorStr = colorStr.replaceRange(0, 2, '0xff');
    }
    // colorString为7位，如#000000
    if (colorStr.startsWith('#') && colorStr.length == 7) {
      colorStr = colorStr.replaceRange(0, 1, '0xff');
    }

    Color resultColor = Colors.white;
    try {
      // 先分别获取色值的RGB通道
      Color color = Color(int.parse(colorStr));
      int red = color.red;
      int green = color.green;
      int blue = color.blue;
      // 通过fromRGBO返回带透明度和RGB值的颜色
      resultColor = Color.fromRGBO(red, green, blue, alpha);
    } catch (e) {
      AssertionError('颜色格式错误');
    }

    return resultColor;
  }
}
