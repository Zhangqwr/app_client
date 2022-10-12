import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/regs.dart';

extension StringExtension on String {
  /// 删除所有的金钱标志
  String trimCurrencySymbol() {
    return replaceAll(Regs.currencyIdentifier, '');
  }

  /// 格式化为带有货币符号的字符串
  /// currency: 货币名称
  /// separator: 符号和数字直接的分隔符
  String insertSymbolAtStart({
    String? currency,
    String? separator,
  }) {
    return (currency ?? defaultUserModel.currency()).toCurrencySymbol() +
        (separator ?? '') +
        this;
  }

  /// 格式化为带有货币符号的字符串
  /// currency: 货币名称
  /// separator: 符号和数字直接的分隔符
  String insertSymbolAtEnd({
    String? currency,
    String? separator,
  }) {
    return this +
        (separator ?? '') +
        (currency ?? defaultUserModel.currency()).toCurrencySymbol();
  }

  /// 转换成double类型。若失败使用默认值
  double toDoubleOr(double value) {
    try {
      return double.parse(this);
    } catch (_) {
      return value;
    }
  }

  /// 转换成int类型。若失败使用默认值
  int toIntOr(int value) {
    try {
      return int.parse(this);
    } catch (_) {
      return value;
    }
  }

  /// 转换成币种符合
  String toCurrencySymbol() {
    if (toLowerCase() == 'thb') {
      return "฿";
    }
    if (toLowerCase() == 'cny') {
      return "￥";
    }
    if (toLowerCase() == 'usd') {
      return "\$";
    }
    return "";
  }

  /// 删除JSON字符中多于的 \ 等字符
  String trimJSONChars() {
    return replaceAll("\"{", "{").replaceAll("}\"", "}").replaceAll("\\", "");
  }

  /// 生成cookie的通用domain
  String get wildcardDomain => "." + this;

  /// 将字符串编码为query字段可用的值。
  /// 根据 http://rfc2cn.com/rfc3986.html (2.3条）
  /// "-" / "." / "_" / "~" 在query中出现是合法的，但是部分app无法识别，
  /// 导致点击链接进入浏览器时携带参数不完整。
  String get asUriQuery => Uri.encodeQueryComponent(this)
      .replaceAll("-", "%2D")
      .replaceAll(".", "%2E")
      .replaceAll("_", "%5F")
      .replaceAll("~", "%7E");

  /// overflow: TextOverflow.ellipsis,
  /// 缺陷：会将长字母、数字串整体显示省略
  /// 解决办法：将每个字符串之间插入零宽空格
  String breakWord() {
    String breakWord = '';
    this.runes.forEach((element) {
      breakWord += String.fromCharCode(element);
      breakWord += '\u200B';
    });
    return breakWord;
  }
}
