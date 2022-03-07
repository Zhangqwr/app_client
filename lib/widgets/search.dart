import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key, required this.callBack}) : super(key: key);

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
                padding: const EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                  color: AppColors.fromHex('#F7F8FA'),
                  borderRadius: BorderRadius.circular((17.0)),
                ),
                child: Row(
                  children: [
                    IconFont(
                      IconNames.icon_search,
                      size: 16,
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: TextField(
                          style: TextStyle(
                            color: AppColors.fromHex("#333333"),
                            decoration: TextDecoration.none,
                          ),
                          decoration: InputDecoration(
                            isCollapsed: true,
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: AppColors.fromHex("#C6C6C6"),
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
            constraints: const BoxConstraints(maxWidth: 30, maxHeight: 20),
            padding: const EdgeInsets.only(right: 10),
          ),
        ],
      ),
    );
  }
}
