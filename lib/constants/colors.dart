import 'package:cs2go_app/utils/flutter_log.dart';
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

  /// 主体黄色字符串
  static const String primaryYellowStr = '#FF6B10';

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

  /// 警示背景
  static const Color alarmRedBg = Color(0x1AF43040);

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
  static Color tipsBackgroundColor = AppColors.fromHex('#14191E');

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

  /// 磨损度组件中默认的款式颜色
  static const String defaultAccessoryAbrasionPhaseColor = '333333';

  /// 颜色创建方法
  /// - [colorString] 颜色值
  /// - [alpha] 透明度(默认1，0-1)
  ///
  /// 可以输入多种格式的颜色代码，如: 0x000000,0xff000000,#000000
  static Color fromHex(String hexColor, {double? alpha}) {
    // 默认白色（转换出错也返回白色，开发环境下进行提示）
    Color resultColor = Colors.white;
    try {
      // 必须使用大写进行替换
      hexColor =
          hexColor.toUpperCase().replaceAll("#", "").replaceAll("0X", "");
      if (hexColor.length == 6) {
        double realAlpha = alpha ?? 1.0;
        if (realAlpha < 0) realAlpha = 0;
        if (realAlpha > 1.0) realAlpha = 1.0;
        final alphaStr =
            (255.0 * realAlpha).round().toRadixString(16).toUpperCase();
        hexColor = alphaStr + hexColor;
      }
      resultColor = Color(int.parse(hexColor, radix: 16));
    } catch (e) {
      Log.d("颜色转换出错");
    }
    return resultColor;
  }
}
