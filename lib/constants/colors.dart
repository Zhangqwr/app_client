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
///
class AppColors {
  static const Color appBackground = Color(0xFFF3F3F5);
  static const Color barBackground = Color(0xFFFFFFFF);
  static const Color selectedText = Color(0xFF060707);
  static const Color unselectedText = Color(0xFF858585);

  /// 设置相关
  static const Color settingTitle = Color(0xFF000000);
  static const Color settingArrow = Color(0xFF696B8C);
  static const Color settingCardBackground = Color(0xFF3A517E);
  static const Color settingBackground = Color(0xFF303245);

  static const Color disabledBtn = Color(0xFF646470);
  static const Color disabledBtnText = Color(0xFF92929B);
  static const Color primaryBtn = Color(0xFFFEC030);
  static const Color primaryBtnText = Color(0xFF094447);
  static const Color linkText = Color(0xFF626780);
  static const Color subtitleText = Color(0xFF8486A5);
  static const Color loginText = Color(0xFFC5C5C5);

  static const Color goldText = Color(0xFFF5D243);

  static const Color divider = Color(0xFFDCDCDC);
  static const Color settingDivider = Color(0x26000000);

  /// 主文本 灰色
  static const Color primaryText = Color.fromARGB(255, 45, 45, 47);

  /// 第二种控件-背景色 淡灰色
  static const Color secondaryElement = Color.fromARGB(255, 246, 246, 246);

  /// 灰色块
  static const Color greyBlock = Color(0xFFF3F4F6);

  /// 主体黄色
  static const Color primaryYellow = Color(0xFFFFBB34);

  /// 警示红色
  static const Color alarmRed = Color(0xFFF43040);

  /// 代表顺利绿色
  static const Color okGreen = Color(0xFF50CAA4);

  /// 文本灰
  static const Color textGrey = Color(0xFF8F8F8F);


}

class Colours {
  static const Color dark_bg_color = AppColors.appBackground;
  static const Color dark_text = Color(0xFFB8B8B8);
  static const Color darker_text = Color(0xFF8B8B8B);
  static const Color orange = Color(0xFFFF8547);

  // content 背景色
  static const Color app_main = AppColors.appBackground;

  // 文本
  static const Color color_text = Colors.white;

  // 文本灰色
  static const Color color_graytext = Color(0xFF64696E); // Color(0xFFD6D6D6);

  // 主题色1类
  static const Color color_theme_EDFF = Color(0xFF36EDFF);

  // 主题色2类
  static const Color color_theme_D243 = Color(0xFFF5D243);

  // AppBar文本
  static const Color appBar_textColor = Color(0xFFFFFFFF);

  // 警告
  static const Color warning = Color(0xFFE2433F);

  // button 文本颜色
  static const Color button_color = Color(0xFF094447);

  // 交易报价背景色
  static const Color transaction_bg = Color(0xFF2C2E42);

  // 分隔线
  static const Color dividingLine = Color(0xFF3E4058);

  static const Color tradingSplit = Color(0xFF212234);

  // input
  static const Color inputPlaceholderColor = Color(0xFFC6C6C6);

  static const Color inputIconColor = Color(0xFFFFBB34);

  // 黑色加粗大字体
  static const Color titleFontWeightBold = Color(0xFF020202);

  static const Color titleTitleBold = Color(0xFF999999);

  // 武器品质颜色
  static const Color qualityColor = Color(0xFFEFAD4D);

  //登录输入框文本颜色
  static const Color loginInputColor = Color(0xFF1C1C1C);

  //登录下划线颜色
  static const Color loginInputBorderColor = Color(0xFFEEEEEE);

  //登录禁用背景颜色
  static const Color loginBtnDisableColor = Color(0xffEDEDED);

  //登录禁用文字颜色
  static const Color loginTextDisableColor = Color(0xffBEBEBE);

  //登录可用文字颜色
  static const Color loginTextableColor = Color(0xff181723);

  static const Color profileText = Color(0xFF8b8b8b);

  /// 颜色创建方法
  /// - [colorString] 颜色值
  /// - [alpha] 透明度(默认1，0-1)
  ///
  /// 可以输入多种格式的颜色代码，如: 0x000000,0xff000000,#000000
  static Color ADColor(String colorString, {double alpha = 1.0}) {
    String colorStr = colorString;
    // colorString未带0xff前缀并且长度为6
    if (!colorStr.startsWith('0xff') && colorStr.length == 6) {
      colorStr = '0xff' + colorStr;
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
      print("颜色生成错误${e}");
    }

    return resultColor;
  }
}
