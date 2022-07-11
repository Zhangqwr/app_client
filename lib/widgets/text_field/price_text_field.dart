import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/utils/regs.dart';
import 'package:cs2go_app/utils/text_field/currency_text_input_formatter.dart';
import 'package:cs2go_app/utils/text_field/decimal_text_input_formatter.dart';
import 'package:cs2go_app/utils/text_field/range_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef PriceTextFieldBuilder = TextField Function(
  BuildContext context,
  TextEditingController? editingController,
  TextInputType keyboardType,
  List<TextInputFormatter> inputFormatters,
  FocusNode focusNode,
);

/// 价格输入框。支持输入范围限制、数字格式、添加货币符号。
class PriceTextField extends StatefulWidget {
  const PriceTextField({
    Key? key,
    required this.builder,
    this.editingController,
    this.focusNode,
    this.min = "0.02",
    this.max = "999999.00",
    this.currency,
    this.currencySymbol,
    this.keepEmptyValue = false,
  }) : super(key: key);

  final PriceTextFieldBuilder builder;
  final FocusNode? focusNode;
  final TextEditingController? editingController;

  /// 最小价格。默认 0.02
  final String min;

  /// 最大价格。默认 999_999.00
  final String max;

  /// 货币名称。若不为空，会在数字前面添加对应符号。[currency]和[currencySymbol]使用一个就行
  final String? currency;

  /// 货币符号。若不为空，会在数字前面添加。优先级高于[currency]。[currency]和[currencySymbol]使用一个就行
  final String? currencySymbol;

  /// 保持空值，输入框为空白时，不主动填充最小值
  final bool keepEmptyValue;

  @override
  State<PriceTextField> createState() => _PriceTextFieldState();
}

class _PriceTextFieldState extends State<PriceTextField> {
  late final _focusNode = FocusNode();

  FocusNode get _usedFocusNode => widget.focusNode ?? _focusNode;

  String? get _usedCurrencySymbol =>
      widget.currencySymbol ?? widget.currency?.toCurrencySymbol();

  /// 其他格式化器
  late final _textFormatter = [
    FilteringTextInputFormatter.allow(
      _usedCurrencySymbol != null
          ? Regs.priceWithCurrencyIdentifier
          : Regs.price,
    ),
    if (_usedCurrencySymbol != null)
      PrefixTextInputFormatter(value: _usedCurrencySymbol!, cutMode: true),
    DecimalTextInputFormatter(maxIntegerLength: 6, maxDecimalLength: 2),
    RangeTextInputFormatter(from: widget.min, to: widget.max),
    if (_usedCurrencySymbol != null)
      PrefixTextInputFormatter(value: _usedCurrencySymbol!),
  ];

  /// 内置的controller，若初始化没有提供，则使用
  late final _editingController = TextEditingController();

  TextEditingController get _usedTextEditingController =>
      widget.editingController ?? _editingController;

  @override
  void initState() {
    super.initState();
    if (_usedTextEditingController.text.isNotEmpty) {
      _formatTextEditingController();
    }
    _usedFocusNode.addListener(_onFocusNodeChanged);
  }

  @override
  void dispose() {
    _usedFocusNode.removeListener(_onFocusNodeChanged);
    super.dispose();
  }

  _onFocusNodeChanged() {
    if (!_usedFocusNode.hasFocus) {
      _formatTextEditingController();
    }
  }

  /// 对TextEditingController的内容进行格式化
  _formatTextEditingController() {
    final value =
        TextEditingValue.empty.copyWith(text: _usedTextEditingController.text);

    final decimalFormatter = _textFormatter
            .firstWhere((element) => element is DecimalTextInputFormatter)
        as DecimalTextInputFormatter;
    final rangeFormatter = _textFormatter
            .firstWhere((element) => element is RangeTextInputFormatter)
        as RangeTextInputFormatter;
    decimalFormatter.enableDotFormatter = true;
    rangeFormatter.autoFixWhenLessThenFrom = true;

    /// 其他格式化
    TextEditingValue ret = value;
    for (final element in _textFormatter) {
      ret = element.formatEditUpdate(ret, ret);
    }

    var apply = true;
    // 需要保持空值，并且输入框为空时，不应用数据
    if (widget.keepEmptyValue && _usedTextEditingController.text.isEmpty) {
      apply = false;
    }
    if (apply) {
      _usedTextEditingController.text = ret.text;
    }

    decimalFormatter.enableDotFormatter = false;
    rangeFormatter.autoFixWhenLessThenFrom = false;
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(
      context,
      _usedTextEditingController,
      const TextInputType.numberWithOptions(decimal: true),
      _textFormatter,
      _usedFocusNode,
    );
  }
}
