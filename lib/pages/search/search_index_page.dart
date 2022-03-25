import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/widgets/goods_filter_list_view.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/local_storage.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

import 'components/search_widget.dart';

class SearchIndexPage extends StatefulWidget {
  // 获取关键字结果（回车之后将keyword回传）x
  final bool? getKeyWorkResult;

  const SearchIndexPage({Key? key, this.getKeyWorkResult}) : super(key: key);

  @override
  _SearchIndexPageState createState() => _SearchIndexPageState();
}

class _SearchIndexPageState extends State<SearchIndexPage> {
  late TextEditingController _textFieldController;
  late FocusNode? _focus;
  String? _textValue = '';

  /// 关键字列表
  List<String> _keywordList = [];

  /// 热门搜索关键字列表
  final List<dynamic> _hotKeyWordList = [];

  ///搜索高度
  double _searchBarHeight = kToolbarHeight;

  /// 当前展示的内容序号
  var currentShowIndex = 0;

  // 负责主体列表数据及刷新
  late MarketHomeDataListModel _listModel;
  GoodsFilterListView? _contentList;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _setTextEditingController();
    _getKeyword();
    _searchInit();

    // 先初始化，可能需要页面初始化的数据，进行网络请求（筛选参数）
    _listModel = MarketHomeDataListModel();

    // 只能延时操作，直接调用会Crash
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(context).requestFocus(_focus);
    });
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

  /// 初始化输入框Controller
  _setTextEditingController() {
    _focus = FocusNode();
    _textFieldController = TextEditingController.fromValue(TextEditingValue(
        // 设置内容
        text: _textValue!,
        // 保持光标在最后
        selection: TextSelection.fromPosition(TextPosition(
            affinity: TextAffinity.downstream, offset: _textValue!.length))));
  }

  /// 读取历史记录
  void _getKeyword() async {
    var keywords = await LocalStorage.getStringList(LocalStorage.keyWord);
    if (keywords != null && keywords.isNotEmpty) {
      var reversed = keywords.reversed.toList();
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
    if (key == null) {
      return;
    }
    var keywords = await LocalStorage.getStringList(LocalStorage.keyWord);
    if (keywords != null) {
      // 已经有了，删掉
      if (keywords.contains(key)) {
        keywords.remove(key);
      }
      // 本此搜索的添加到最后
      keywords.add(key);

      // 限制保存数量(布局上暂时不能限制两行自适应，所以先限制总数量)
      const maxNum = 10;
      if (keywords.length > maxNum) {
        keywords.removeRange(0, keywords.length - maxNum);
      }

      LocalStorage.saveStringList(LocalStorage.keyWord, keywords);
    } else {
      LocalStorage.saveStringList(LocalStorage.keyWord, [key]);
    }
    _getKeyword();
  }

  /// 创建历史搜索Item
  List<Widget> _historyItem(BuildContext context) {
    List<Widget> widgets = [];
    for (int i = 0; i < _keywordList.length; i++) {
      final value = _keywordList[i];
      widgets.add(GestureDetector(
        child: SizedBox(
          height: 26,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.color666,
                  fontSize: 12,
                  decoration: TextDecoration.none,
                  fontWeight: fontWeightRegular,
                ),
              )
            ],
          ),
        ),
        onTap: () {
          _textFieldController.text = value;
          _getTipsResult();
        },
      ));
      if (i < _keywordList.length - 1) {
        widgets.add(Container(
          height: 26,
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Container(
            color: AppColors.grayDark,
            width: 1,
          ),
        ));
      }
    }
    return widgets;
    return _keywordList
        .map((value) => GestureDetector(
              child: Container(
                height: 26,
                // padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.fromHex("#F8F8F7"),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      value,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.fromHex("#6A6A6A"),
                        fontSize: 12,
                        decoration: TextDecoration.none,
                        fontWeight: fontWeightRegular,
                      ),
                    )
                  ],
                ),
              ),
              onTap: () {
                _textFieldController.text = value;
                _getTipsResult();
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  border: Border.all(
                      color: value.highlight == 1 ? Colors.red : Colors.grey,
                      width: 0.5)),
              child: Text(
                '${value.keyword}',
                style: value.highlight == 1
                    ? const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        decoration: TextDecoration.none,
                        fontWeight: fontWeightRegular,
                      )
                    : const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        decoration: TextDecoration.none,
                        fontWeight: fontWeightRegular,
                      ),
              ),
            ),
            onTap: () {
              Flog("点击热门搜索$value");
            },
          ),
        )
        .toList();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _textFieldController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _searchBarHeight = navBarHeight(context);
    return Scaffold(
      body: Column(
        children: <Widget>[
          Container(
            color: AppColors.colorFFF,
            // color: Colors.red,
            padding: EdgeInsets.only(top: duPaddingTop(context)),
            child: SearchWidget(
              searchHeight: _searchBarHeight,
              allowEditing: true,
              controller: _textFieldController,
              focus: _focus,
              onValueChangedCallBack: (value) {
                setState(() {
                  _textValue = value;
                  if (value == '') {
                    currentShowIndex = 0;
                  }
                });
                if (value == '') {
                  _textFieldController.text = '';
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
          Expanded(
              child: Container(
            child: _buildCurrentShowWidget(context),
          ))
        ],
      ),
    );
  }

  /// 处理当前需要展示的视图
  Widget _buildCurrentShowWidget(BuildContext context) {
    if (currentShowIndex == 0) {
      return _searchInitWidget(context);
    } else if (currentShowIndex == 1) {
      return _buildContentListWidget();
    } else {
      return Container();
    }
  }

  /// 获取搜索结果内容视图
  Widget _buildContentListWidget() {
    _contentList ??= GoodsFilterListView(model: _listModel);
    return _contentList!;
  }

  /// 搜索历史、热门搜索组件
  Widget _searchInitWidget(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
            padding: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(4)),
            child: Column(
              children: <Widget>[
                // 搜索历史标题栏
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        S.current.searchHistory,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          decoration: TextDecoration.none,
                          fontWeight: fontWeightMedium,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(right: 10),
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
                // 搜索历史详情
                Container(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _historyItem(context),
                  ),
                ),
                // 热门搜索标题栏
                // Container(
                //   margin: EdgeInsets.only(top: 10),
                //   padding: EdgeInsets.all(16),
                //   alignment: Alignment.centerLeft,
                //   child: Text(
                //     '热门搜索',
                //     style: TextStyle(
                //       color: Colors.black,
                //       fontSize: 14,
                //       decoration: TextDecoration.none,
                //       fontWeight: fontWeightMedium,
                //     ),
                //   ),
                // ),
                // // 热门搜索详情
                // Container(
                //   padding: EdgeInsets.fromLTRB(10, 0, 10, 20),
                //   alignment: Alignment.centerLeft,
                //   child: Wrap(
                //     spacing: 5,
                //     runSpacing: 10,
                //     children: _hotItem(context),
                //   ),
                // ),
              ],
            ),
          ),
        )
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
    final key = _textFieldController.text;
    _focus?.unfocus();
    if (key.isNotEmpty) {
      _saveKey(key);
      if (widget.getKeyWorkResult != null && widget.getKeyWorkResult! == true) {
        AutoRouter.of(context).pop<String>(key);
      } else {
        currentShowIndex = 1;
        // 更新关键字
        _listModel.setFilterParameterWithKeyWord(key);
      }
    } else {}
  }
}
