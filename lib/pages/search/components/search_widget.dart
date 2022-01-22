import 'dart:async';

import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

typedef void OnValueChanged(String value);
typedef void OnBtnClick(String value);
typedef void OnSubmitted(String value);

class SearchWidget extends StatefulWidget {
  final String? textValue;
  final double paddingV;

  ///{@macro 输入框变化,回调时间,默认500毫秒}
  final int textChangeDuration;
  final String? hintText;
  final double searchHeight;
  final TextEditingController controller;
  final OnValueChanged? onValueChangedCallBack;
  final OnBtnClick? onBtnClick;
  final OnSubmitted? onSubmitted;

  SearchWidget(
      {this.textValue = '',
      this.searchHeight = 48.0,
      this.paddingV = 8,
      required this.controller,
      this.hintText,
      this.textChangeDuration = 500,
      this.onBtnClick,
      this.onValueChangedCallBack,
      this.onSubmitted});

  @override
  _SearchGoodsState createState() => _SearchGoodsState();
}

class _SearchGoodsState extends State<SearchWidget> {
  late TextEditingController _controller;

  @override
  void initState() {
    // TODO: implement initState
    // if (widget.controller == null) {
    //   throw Exception('TextEditingController 没有初始化');
    // }
    setState(() {
      _controller = widget.controller;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // if (widget.controller == null) {
    //   throw Exception('TextEditingController 没有初始化');
    // }
    return Container(
      decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(color: Color(0xFFEAEAEA), width: 0.5))),
      height: widget.searchHeight,
      child: Row(
        children: <Widget>[
          Container(
            width: 32,
            height: widget.searchHeight,
            margin: EdgeInsets.symmetric(vertical: widget.paddingV),
            padding: EdgeInsets.only(left: 6),
            child: Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  primary: Colors.transparent,
                  elevation: 0,
                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 3),
                ),
                onPressed: () {
                  if (widget.onBtnClick != null) {
                    widget.onBtnClick!(_controller.text);
                  }
                },
                child: IconFont(
                  IconNames.icon_return,
                  size: 14,
                ),
              ),
            ),
          ),
          Expanded(
            child: Stack(
              children: <Widget>[
                // 输入框整体背景
                Container(
                  decoration: new BoxDecoration(
                      color: Colours.ADColor("#F7F8FA"),
                      border: Border.all(color: Colors.grey[100]!, width: 0.1),
                      borderRadius: new BorderRadius.circular(20)),
                  margin: EdgeInsets.symmetric(vertical: widget.paddingV),
                ),
                // 输入icon、输入框、清空按钮
                Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(left: 12),
                        child: IconFont(
                          IconNames.icon_search,
                          size: 14,
                        ),
                      ),
                      Expanded(
                        child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            child: TextField(
                              style: TextStyle(
                                color: Colours.ADColor("#333333"),
                                fontSize: 12,
                                decoration: TextDecoration.none,
                                fontWeight: fontWeightRegular,
                              ),
                              decoration: InputDecoration(
                                  hintText: TextUtil.isEmpty(widget.hintText)
                                      ? ''
                                      : widget.hintText,
                                  hintStyle: TextStyle(
                                    color: Colours.ADColor("#C6C6C6"),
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
                              onChanged: (textValue) {
                                _startTimer(textValue);
                              },
                              controller: _controller,
                            )),
                      ),
                      if (!TextUtil.isEmpty(_controller.text))
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            setState(() {
                              _controller.clear();
                              widget.onValueChangedCallBack!('');
                            });
                          },
                          child: Container(
                            // width: 20,
                            height: widget.searchHeight,
                            // margin: EdgeInsets.only(right: 8),
                            child: Row(
                              children: [IconFont(
                                IconNames.icon_close,
                                color: "#C8C8C8",
                                size: 10,
                              ),SizedBox(width: 15,)],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
    );
  }

  Timer? timer;

  _startTimer(String value) {
    if (timer != null) {
      timer!.cancel();
    }
    timer = Timer(Duration(milliseconds: widget.textChangeDuration), () {
      setState(() {
        // _controller.text = value.trim();
        if (widget.onValueChangedCallBack != null) {
          widget.onValueChangedCallBack!(_controller.text);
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
