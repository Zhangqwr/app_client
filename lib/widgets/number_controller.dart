import 'package:cs2go_app/widgets/text_field/integer_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef NumberControllerValueChanged = Function(int value);

class NumberControllerWidget extends StatefulWidget {
  /// 高度
  final double height;

  /// 输入框的宽度 总体宽度为自适应
  final double width;

  /// 按钮的宽度
  final double iconWidth;

  /// 按钮的高度
  final double iconHeight;

  /// 默认输入框显示的数量
  final int defaultValue;

  /// 运行的最小值。默认 1
  final int minValue;

  /// 运行的最大值。默认99
  final int maxValue;

  /// 点击减号任意一个回调 数量
  final NumberControllerValueChanged onValueChanged;

  const NumberControllerWidget({
    Key? key,
    this.height = 27,
    this.width = 65,
    this.iconWidth = 27,
    this.iconHeight = 27,
    this.defaultValue = 1,
    this.minValue = 1,
    this.maxValue = 99,
    required this.onValueChanged,
  }) : super(key: key);

  @override
  _NumberControllerWidgetState createState() => _NumberControllerWidgetState();
}

class _NumberControllerWidgetState extends State<NumberControllerWidget> {
  var textController = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    textController.text = widget.defaultValue.toString();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    super.dispose();
  }

  _onFocusChanged() {
    if (!_focusNode.hasFocus && textController.text == '') {
      textController.text = '1';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SizedBox(
          height: widget.height,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              //减号
              buildCustomIconButton(icon: Icons.remove, isAdd: false),
              //输入框
              Container(
                width: widget.width,
                height: widget.height,
                margin: const EdgeInsets.only(left: 5, right: 5),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F4),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: IntegerTextField(
                  min: "${widget.minValue}",
                  max: "${widget.maxValue}",
                  focusNode: _focusNode,
                  editingController: textController,
                  builder: (BuildContext context,
                      TextEditingController? editingController,
                      TextInputType keyboardType,
                      List<TextInputFormatter> inputFormatters,
                      FocusNode focusNode) {
                    return TextField(
                      controller: editingController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14),
                      enableInteractiveSelection: false,
                      inputFormatters: inputFormatters,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        contentPadding:
                            EdgeInsets.only(left: 0, top: 10, right: 0),
                        border: OutlineInputBorder(
                          gapPadding: 0,
                          borderSide: BorderSide(
                            width: 0,
                            style: BorderStyle.none,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        // 保持光标在文本最后
                        // textController.value = TextEditingValue(
                        //   text: textController.text,
                        //   selection: TextSelection.fromPosition(
                        //     TextPosition(
                        //       affinity: TextAffinity.downstream,
                        //       offset: textController.text.length,
                        //     ),
                        //   ),
                        // );
                        widget.onValueChanged(
                            value != '' ? int.parse(value) : widget.minValue);
                      },
                    );
                  },
                ),
              ),
              //加号
              buildCustomIconButton(icon: Icons.add, isAdd: true),
            ],
          ),
        )
      ],
    );
  }

  Widget buildCustomIconButton({IconData? icon, required bool isAdd}) {
    return Container(
      width: widget.iconWidth,
      height: widget.iconHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F4),
        borderRadius: BorderRadius.circular(3),
      ),
      child: IconButton(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        iconSize: 20,
        padding: const EdgeInsets.all(0),
        icon: Icon(icon),
        onPressed: () {
          try {
            var num = int.parse(textController.text);
            if (isAdd) {
              if (num >= widget.maxValue) {
                return;
              }
              num++;
              textController.text = '$num';
              textController.selection =
                  TextSelection.collapsed(offset: textController.text.length);
              widget.onValueChanged(num);
            } else {
              if (num <= widget.minValue) {
                return;
              }
              num--;
              textController.text = '$num';
              textController.selection =
                  TextSelection.collapsed(offset: textController.text.length);
              widget.onValueChanged(num);
            }
          } catch (_) {
            textController.text = '${widget.minValue}';
            textController.selection =
                TextSelection.collapsed(offset: textController.text.length);
            widget.onValueChanged(widget.minValue);
          }
        },
      ),
    );
  }
}
