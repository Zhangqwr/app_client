import 'package:cs2go_app/utils/regs.dart';
import 'package:cs2go_app/utils/text_field/currency_text_input_formatter.dart';
import 'package:cs2go_app/utils/text_field/range_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/view_model/user_model.dart';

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
    this.enableCurrency = true,
  }) : super(key: key);

  final PriceTextFieldBuilder builder;
  final FocusNode? focusNode;
  final TextEditingController? editingController;

  /// 最小价格。默认 0.02
  final String min;

  /// 最大价格。默认 999_999.00
  final String max;

  /// 是否开启在数字前面加上货币符号。默认true
  final bool enableCurrency;

  @override
  State<PriceTextField> createState() => _PriceTextFieldState();
}

class _PriceTextFieldState extends State<PriceTextField> {
  late final _focusNode = FocusNode();
  FocusNode get _usedFocusNode => widget.focusNode ?? _focusNode;

  /// 单独出来，便于输入失去焦点时的格式化
  late final _rangeFormatter =
      RangeTextInputFormatter(from: widget.min, to: widget.max);

  /// 其他格式化器
  late final _groupFormatter = [
    FilteringTextInputFormatter.allow(Regs.priceWithCurrencyIdentifier),
    if (widget.enableCurrency)
      CurrencyTextInputFormatter(
          currencyIdentifier: currencySymbol(
        '',
      )),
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

    /// 范围格式化
    final rangeRet = _rangeFormatter.formatValue(value, force: true);

    /// 其他格式化
    TextEditingValue ret = rangeRet;
    for (final element in _groupFormatter) {
      ret = element.formatEditUpdate(ret, ret);
    }
    _usedTextEditingController.text = ret.text;
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(
      context,
      _usedTextEditingController,
      const TextInputType.numberWithOptions(decimal: true),
      [_rangeFormatter, ..._groupFormatter],
      _usedFocusNode,
    );
  }
}
