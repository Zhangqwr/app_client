import 'dart:async';

import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// 点击该组件事件（没有编辑功能的搜索框点击时触发）
typedef OnEditingClick = void Function(String value);
// 值改变事件
typedef OnValueChanged = void Function(String value);
// 点击返回按钮事件
typedef OnBtnClick = void Function(String value);
// 点击回车搜索按钮事件
typedef OnSubmitted = void Function(String value);

// 自定义搜索输入框的默认高度
const double kCustomDefaultSearchBarHeight = 48.0;

class SearchWidget extends StatefulWidget {
  final String? textValue;
  final double paddingV;

  ///{@macro 输入框变化,回调时间,默认500毫秒}
  final int textChangeDuration;
  final String? hintText; // 提示文字
  final bool allowEditing; // 有返回按钮，可以输入
  final double searchHeight; // 搜索框高度
  final double fontSize; // 字体大小
  final TextEditingController controller; // 输入控制器
  final FocusNode? focus; // 焦点控制
  final bool? hiddenBorder; // 默认有一个边框，如果要隐藏，则跟输入框背景相同
  final Color inputBgColor; // 输入框背景色，默认是白色
  final OnEditingClick? onEditingClick;
  final OnValueChanged? onValueChangedCallBack;
  final OnBtnClick? onBtnClick;
  final OnSubmitted? onSubmitted;

  /// 是否允许清除按钮。默认true。在有输入内容时才会显示
  final bool allowClearButton;

  const SearchWidget({
    Key? key,
    this.textValue = '',
    this.searchHeight = kCustomDefaultSearchBarHeight,
    this.inputBgColor = Colors.white,
    this.paddingV = 5,
    this.fontSize = 12,
    required this.controller,
    this.focus,
    this.hintText,
    this.allowEditing = false,
    this.hiddenBorder,
    this.textChangeDuration = 500,
    this.onEditingClick,
    this.onBtnClick,
    this.onValueChangedCallBack,
    this.onSubmitted,
    this.allowClearButton = true,
  }) : super(key: key);

  @override
  _SearchGoodsState createState() => _SearchGoodsState();
}

class _SearchGoodsState extends State<SearchWidget> {
  TextEditingController get textFieldController => widget.controller;

  FocusNode? get focus => widget.focus;

  Color get _inputBgColor => widget.inputBgColor;

  String? get _hintText {
    if (widget.hintText != null) {
      return widget.hintText;
    }
    return S.of(context).hintsSearchAccessory;
  }

  @override
  void initState() {
    super.initState();

    /// 不允许编辑时，需要监听外部改变
    if (!widget.allowEditing) {
      textFieldController.addListener(() {
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // if (widget.controller == null) {
    //   throw Exception('TextEditingController 没有初始化');
    // }
    return Stack(
      children: [
        SizedBox(
          height: widget.searchHeight,
          child: Row(
            children: <Widget>[
              widget.allowEditing
                  ? Container(
                      width: 32,
                      height: widget.searchHeight,
                      margin: EdgeInsets.symmetric(vertical: widget.paddingV),
                      padding: const EdgeInsets.only(left: 6),
                      child: Center(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.transparent,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 0, vertical: 3),
                          ),
                          onPressed: () {
                            if (widget.onBtnClick != null) {
                              widget.onBtnClick!(textFieldController.text);
                            }
                          },
                          child: IconFont(
                            IconNames.icon_return,
                            size: 14,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(width: Dimens.screenPadding),
              Expanded(
                child: Stack(
                  children: <Widget>[
                    // 输入框整体背景
                    Container(
                      decoration: BoxDecoration(
                          color: widget.hiddenBorder == true
                              ? _inputBgColor
                              : const Color(0xFF2B2B33),
                          border: Border.all(
                              color: widget.hiddenBorder == true
                                  ? _inputBgColor
                                  : const Color(0xFF2B2B33),
                              width: 1),
                          borderRadius: BorderRadius.circular(4)),
                      margin: EdgeInsets.symmetric(vertical: widget.paddingV),
                      child: Container(
                        decoration: BoxDecoration(
                            color: _inputBgColor,
                            borderRadius: BorderRadius.circular(4)),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                      ),
                    ),
                    // 输入icon、输入框、清空按钮
                    Center(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.only(left: 12),
                            child: IconFont(
                              IconNames.icon_search,
                              size: 14,
                            ),
                          ),
                          Expanded(
                            child: Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: TextField(
                                  style: TextStyle(
                                    color: AppColors.color333,
                                    fontSize: widget.fontSize,
                                    decoration: TextDecoration.none,
                                    fontWeight: fontWeightRegular,
                                  ),
                                  decoration: InputDecoration(
                                      isCollapsed: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical:
                                              inputFiledVerticalPadding()),
                                      // fillColor: Colors.green,
                                      // filled: true,
                                      hintText: _hintText,
                                      hintStyle: const TextStyle(
                                        color: AppColors.color666,
                                      ),
                                      border: InputBorder.none),
                                  textInputAction: TextInputAction.search,
                                  onSubmitted: (text) {
                                    //回车按钮
                                    setState(() {
                                      if (widget.onSubmitted != null) {
                                        widget.onSubmitted!(text);
                                      }
                                    });
                                  },
                                  maxLines: 1,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(30)
                                  ],
                                  onChanged: (textValue) {
                                    _startTimer(textValue);
                                  },
                                  controller: textFieldController,
                                  focusNode: focus,
                                )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: Dimens.screenPadding),
            ],
          ),
        ),
        if (!widget.allowEditing)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              setState(() {
                if (widget.onEditingClick != null) {
                  widget.onEditingClick!(textFieldController.text);
                }
              });
            },
            child: Container(
              height: widget.searchHeight,
            ),
          ),
        if (widget.allowClearButton &&
            !TextUtil.isEmpty(textFieldController.text))
          Positioned(
            right: Dimens.gap8,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() {
                  textFieldController.clear();
                  if (widget.onValueChangedCallBack != null) {
                    widget.onValueChangedCallBack!('');
                  }
                });
              },
              child: SizedBox(
                height: widget.searchHeight,
                child: Row(
                  children: [
                    const SizedBox(
                      width: 15,
                    ),
                    IconFont(
                      IconNames.icon_close,
                      color: "#C8C8C8",
                      size: 12,
                    ),
                    const SizedBox(
                      width: 15,
                    )
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// 计算输入框纵向间距
  double inputFiledVerticalPadding() {
    double height = widget.searchHeight;
    height -= widget.paddingV * 2; // 减去上下间距
    height -= (widget.fontSize + 5); // 减去输入框字体大小，5为字体附加高度
    height *= 0.5; // 算出最终纵向间距
    return height;
  }

  Timer? timer;

  _startTimer(String value) {
    if (timer != null) {
      timer!.cancel();
    }
    timer = Timer(Duration(milliseconds: widget.textChangeDuration), () {
      setState(() {
        // _textFieldController.text = value.trim();
        if (widget.onValueChangedCallBack != null) {
          widget.onValueChangedCallBack!(textFieldController.text);
        }
      });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    if (timer != null) {
      timer!.cancel();
      timer = null;
    }
  }
}
