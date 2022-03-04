import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  SearchPage({Key? key, required this.callBack}) : super(key: key);

  final Function callBack;

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.barBackground,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                height: 35,
                padding: EdgeInsets.only(left: 10),
                decoration: new BoxDecoration(
                  color: Colours.ADColor('#F7F8FA'),
                  borderRadius: new BorderRadius.circular((17.0)),
                ),
                child: Row(
                  children: [
                    IconFont(
                      IconNames.icon_search,
                      size: 16,
                    ),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        child: TextField(
                          style: TextStyle(
                            color: Colours.ADColor("#333333"),
                            decoration: TextDecoration.none,
                          ),
                          decoration: InputDecoration(
                            isCollapsed: true,
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: Colours.ADColor("#C6C6C6"),
                            ),
                            hintText: '输入饰品名称',
                            border: InputBorder.none,
                          ),
                          textInputAction: TextInputAction.search,
                          onSubmitted: (text) {
                            // 回车按钮
                            widget.callBack(text);
                          },
                          maxLines: 1,
                          onChanged: (textValue) {
                            // 输入数据发生变化
                            widget.callBack(textValue);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: IconFont(IconNames.icon_screen, size: 14, color: '#8C9196'),
            constraints: BoxConstraints(maxWidth: 30, maxHeight: 20),
            padding: EdgeInsets.only(right: 10),
          ),
        ],
      ),
    );
  }
}
