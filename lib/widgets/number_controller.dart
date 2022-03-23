import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NumberControllerWidget extends StatefulWidget {
  //高度
  final double height;

  //输入框的宽度 总体宽度为自适应
  final double width;

  //按钮的宽度
  final double iconWidth;

  //按钮的高度
  final double iconHeight;

  //默认输入框显示的数量
  final int numText;

  //点击加号回调 数量
  final ValueChanged<int> addValueChanged;

  //点击减号回调 数量
  final ValueChanged<int> removeValueChanged;

  //点击减号任意一个回调 数量
  final ValueChanged<int> updateValueChanged;

  const NumberControllerWidget({
    Key? key,
    this.height = 27,
    this.width = 65,
    this.iconWidth = 27,
    this.iconHeight = 27,
    this.numText = 1,
    required this.addValueChanged,
    required this.removeValueChanged,
    required this.updateValueChanged,
  }) : super(key: key);

  @override
  _NumberControllerWidgetState createState() => _NumberControllerWidgetState();
}

class _NumberControllerWidgetState extends State<NumberControllerWidget> {
  var textController = TextEditingController();

  final FocusNode _commentFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    textController.text = widget.numText.toString();
    _commentFocus.addListener(() {
      if (!_commentFocus.hasFocus && textController.text == '') {
        textController.text = '1';
      }
    });
  }

  @override
  void dispose() {
    _commentFocus.dispose();
    super.dispose();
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
                child: TextField(
                  controller: textController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14),
                  enableInteractiveSelection: false,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp('[0-9]+')),
                    LengthLimitingTextInputFormatter(2),
                  ],
                  focusNode: _commentFocus,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.only(left: 0, top: 10, right: 0),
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
                    textController.value = TextEditingValue(
                      text: textController.text,
                      selection: TextSelection.fromPosition(
                        TextPosition(
                          affinity: TextAffinity.downstream,
                          offset: textController.text.length,
                        ),
                      ),
                    );
                    widget
                        .updateValueChanged(value != '' ? int.parse(value) : 1);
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

  Widget buildCustomIconButton({IconData? icon, bool? isAdd}) {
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
          var num = int.parse(textController.text);
          if (!isAdd! && num == 1) return;
          if (isAdd) {
            num++;
            widget.addValueChanged(num);
          } else {
            num--;
            widget.removeValueChanged(num);
          }
          textController.text = '$num';
          widget.updateValueChanged(num);
        },
      ),
    );
  }
}
