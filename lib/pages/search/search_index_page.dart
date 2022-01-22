import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/local_storage.dart';
import 'package:flutter/material.dart';

import 'components/search_widget.dart';

class SearchIndexPage extends StatefulWidget {
  // 获取关键字结果（回车之后将keyword回传）
  final bool? getKeyWorkResult;

  const SearchIndexPage({Key? key, this.getKeyWorkResult})
      : super(key: key);

  @override
  _SearchIndexPageState createState() => _SearchIndexPageState();
}

class _SearchIndexPageState extends State<SearchIndexPage> {
  late TextEditingController _controller;
  String? _textValue = '';

  /// 关键字列表
  var _keywordList = [];

  /// 热门搜索关键字列表
  List<dynamic> _hotKeyWordList = [];

  /// 搜索提示
  List<dynamic> _searchTipsData = [];

  ///搜索高度
  final _searchHeight = kToolbarHeight;

  @override
  void initState() {
    // TODO: implement initState
    // setState(() {
    //   if (widget.params != null) {
    //     _textValue = widget.params!['id'];
    //   }
    // });
    super.initState();
    _setTextEditingController();
    _getKeyword();
    _searchInit();
  }

  /// 搜索初始化
  void _searchInit() async {
    // 初始化热门搜索内容
    // var responseData = await searchInit();
    // if (mounted) {
    //   if (responseData.code == '200') {
    //     var searchInitModel = SearchInitModel.fromJson(responseData.data);
    //     if (searchInitModel.hotKeywordVOList != null) {
    //       setState(() {
    //         _hotKeyWordList = searchInitModel.hotKeywordVOList!;
    //       });
    //     }
    //   }
    // }
  }

  _setTextEditingController() {
    _controller = TextEditingController.fromValue(TextEditingValue(
        // 设置内容
        text: _textValue!,
        // 保持光标在最后
        selection: TextSelection.fromPosition(TextPosition(
            affinity: TextAffinity.downstream, offset: _textValue!.length))));
  }

  /// 读取历史记录
  void _getKeyword() async {
    var sp = await LocalStorage.sp;
    var keyword = sp!.getString(LocalStorage.keyWord);
    if (keyword != null && keyword != '') {
      var split = keyword.split(';');
      // split.removeAt(0);
      var reversed = split.reversed.toList();
      setState(() {
        _keywordList = reversed;
      });
    } else {
      setState(() {
        _keywordList = [];
      });
    }
  }

  /// 清理历史记录
  _clearKeyword() async {
    var sp = await LocalStorage.sp;
    sp!.remove(LocalStorage.keyWord);
    _getKeyword();
  }

  ///本地存储keyword
  void _saveKey(String? key) async {
    var sp = await LocalStorage.sp;
    var keywordStr = sp?.getString(LocalStorage.keyWord);
    if (keywordStr != null) {
      List<String?> split = keywordStr.split(';');
      if (split.indexOf(key) == -1) {
        sp!.setString(LocalStorage.keyWord, keywordStr + ';$key');
      }
    } else {
      sp!.setString(LocalStorage.keyWord, '$key');
    }
  }

  /// 创建历史搜索Item
  _historyItem(BuildContext context) {
    return _keywordList
        .map((value) => GestureDetector(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                margin: EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                decoration: BoxDecoration(
                  color: Colours.ADColor("#F8F8F7"),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '$value',
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colours.ADColor("#6A6A6A"),
                    fontSize: 12,
                    decoration: TextDecoration.none,
                    fontWeight: fontWeightRegular,
                  ),
                ),
              ),
              onTap: () {
                print("选中搜索关键字${value}");
              },
            ))
        .toList();
  }

  /// 创建热门搜索Item
  _hotItem(BuildContext context) {
    return _hotKeyWordList
        .map(
          (value) => GestureDetector(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              margin: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  border: Border.all(
                      color: value.highlight == 1 ? Colors.red : Colors.grey,
                      width: 0.5)),
              child: Text(
                '${value.keyword}',
                style: value.highlight == 1
                    ? TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        decoration: TextDecoration.none,
                        fontWeight: fontWeightRegular,
                      )
                    : TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        decoration: TextDecoration.none,
                        fontWeight: fontWeightRegular,
                      ),
              ),
            ),
            onTap: () {
              print("点击热门搜索${value}");
            },
          ),
        )
        .toList();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print(_searchHeight);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // 顶部搜索栏
            Container(
              child: SearchWidget(
                searchHeight: _searchHeight,
                allowEditing: true,
                controller: _controller,
                onValueChangedCallBack: (value) {
                  setState(() {
                    _textValue = value;
                    if (value == '') {
                      print("需要清空关联搜索结果");
                    }
                  });
                  if (value == '') {
                    _controller.text = '';
                  } else {
                    _getSearchTips();
                  }
                },
                onBtnClick: (value) {
                  Navigator.pop(context);
                },
                onSubmitted: (value) {
                  _getTipsResult();
                },
              ),
            ),
            _searchInitWidget(context),
          ],
        ),
      ),
    );
  }

  _searchInitWidget(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          margin: EdgeInsets.only(top: _searchHeight),
          padding: EdgeInsets.all(16),
          // padding: EdgeInsets.fromLTRB(10, MediaQuery.of(context).padding.top + 15), 10, 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                child: Text(
                  '搜索历史',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    decoration: TextDecoration.none,
                    fontWeight: fontWeightMedium,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () {
                    _clearKeyword();
                  },
                  child: IconFont(
                    IconNames.icon_empty,
                    size: 14,
                  ),
                ),
              )
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
          color: Colors.white,
          alignment: Alignment.centerLeft,
          child: Wrap(
            spacing: 5,
            runSpacing: 10,
            children: _historyItem(context),
          ),
        ),
        Container(
          color: Colors.white,
          margin: EdgeInsets.only(top: 10),
          padding: EdgeInsets.all(16),
          alignment: Alignment.centerLeft,
          child: Text(
            '热门搜索',
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              decoration: TextDecoration.none,
              fontWeight: fontWeightMedium,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(10, 0, 10, 20),
          color: Colors.white,
          alignment: Alignment.centerLeft,
          child: Wrap(
            spacing: 5,
            runSpacing: 10,
            children: _hotItem(context),
          ),
        ),
      ],
    );
  }

  /// 获取关联搜索结果
  void _getSearchTips() async {
    // Map<String, dynamic> params = {'keywordPrefix': _textValue};
    // var responseData = await searchTips(params);
    // if (mounted) {
    //   if (responseData.data != null) {
    //     setState(() {
    //       _searchTipsData = responseData.data;
    //       _isSearchResult = false;
    //       _hasMore = false;
    //       if (_searchTipsData.length == 0) {
    //         _bottomTipsText = '暂时没有您想要的内容';
    //       } else {
    //         _bottomTipsText = '123';
    //       }
    //     });
    //   }
    // }
  }

  /// 回车，触发后续操作
  void _getTipsResult() {
    print(_controller.text);
    _saveKey(_controller.text);
    _getKeyword();
    print("点击回车，回传参数还是继续前行");
    if (widget.getKeyWorkResult != null && widget.getKeyWorkResult! == true) {
      AutoRouter.of(context).pop<String>(_controller.text);
    }
    else {
      print("进入下个页面");
    }
  }
}
