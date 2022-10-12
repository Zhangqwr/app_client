import 'package:cs2go_app/utils/regs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// TextField相关的自定义设置
class CustomTextFieldDefines {
  /*
   键盘类型（带小数点的数字）
   */
  static TextInputType inputTypeDecimals =
      const TextInputType.numberWithOptions(decimal: true);

  /*
   键盘类型（不带小数点的数字）
   */
  static TextInputType inputTypeNumber = TextInputType.number;

  /*
   输入验证（合法的整数或小数）
    */
  static List<TextInputFormatter>? inputFormatterIntegerAndDecimals = [
    FilteringTextInputFormatter.allow(Regs.price),
  ];

  /*
   输入验证（合法的整数）
   */
  static List<TextInputFormatter>? inputFormatterInteger = [
    FilteringTextInputFormatter.allow(Regs.integer),
  ];

  /*
   在结束输入的时候，清理末尾的小数点
   editingController 输入控制器
   */
  static void clearLastDecimalPoint(TextEditingController editingController) {
    String text = editingController.text;
    if (text.isNotEmpty && text.substring(text.length - 1) == '.') {
      editingController.text = text.substring(0, text.length - 1);
    }
  }

  /*
   验证输入的有效的价格（最小0.02，最大99万，去掉末尾的小数点）
   editingController 输入控制器
   */
  static void verificationEffectivePrice(
      TextEditingController editingController) {
    String text = editingController.text;
    double minPrice = 0.02;
    double maxPrice = 990000;
    // 去除末尾小数点
    if (text.isNotEmpty && text.substring(text.length - 1) == '.') {
      text.substring(0, text.length - 1);
    }
    double? number = double.tryParse(text);
    if (number != null) {
      if (number < minPrice) {
        text = '$minPrice';
      }
      if (number > maxPrice) {
        text = '$maxPrice';
      }
    }
    if (text != editingController.text) {
      editingController.text = text;
    }
  }
}
