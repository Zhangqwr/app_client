import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/widgets/goods_filter_list_view.dart';
import 'package:cs2go_app/pages/search/components/light_text.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/local_storage.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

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

  /// 可以展示搜索提示（防止点完搜索按钮，搜索提示的结果回来了，造成显示异常）
  bool canShowTips = false;

  /// 搜索提示
  List<Suggestion> _searchTipsData = [];

  /// 关键字列表
  List<String> _keywordList = [];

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
    _listModel = MarketHomeDataListModel(pageName: PageNameEnum.searchIndex);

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
    // 给输入框添加监听
    _focus?.addListener(() {
      if (!_focus!.hasFocus) {
        canShowTips = false;
      } else {
        canShowTips = true;
      }
    });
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
    } else if (currentShowIndex == 2) {
      return _buildSearchTipsWidget();
    } else {
      return Container();
    }
  }

  /// 创建搜索提示列表
  Widget _buildSearchTipsWidget() {
    return Container(
        color: Colors.white,
        child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: _searchTipsData.length,
            separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  indent: Dimens.screenPadding,
                  endIndent: Dimens.screenPadding,
                ),
            itemBuilder: (context, index) {
              var item = _searchTipsData[index];
              return InkWell(
                onTap: () {
                  _focus?.unfocus();
                  if (!_shouldGetKeyWorkResult(item.marketName)) {
                    NavigatorUtils.push(
                      context,
                      AccessoryCategoryDetailPageRoute(
                        marketHashName: item.marketHashName,
                      ),
                    );
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: Dimens.screenPadding, vertical: 12),
                  child: Row(
                    children: [
                      IconFont(
                        IconNames.icon_search,
                        color: '#999999',
                        size: 14,
                      ),
                      Gaps.hGap10,
                      Expanded(
                        child: LightText(
                            text: item.marketName,
                            lightText: _textValue ?? '',
                            textStyle: TextStyle(
                                fontSize: 24.customFit,
                                color: AppColors.color333),
                            lightStyle: TextStyle(
                                fontSize: 24.customFit,
                                color: AppColors.primaryYellow)),
                      )
                    ],
                  ),
                ),
              );
            }));
  }

  /// 获取搜索结果内容视图
  Widget _buildContentListWidget() {
    _contentList ??= GoodsFilterListView(
      model: _listModel,
      paddingTap: 8,
    );
    return _contentList!;
  }

  /// 搜索历史、热门搜索组件
  Widget _searchInitWidget(BuildContext context) {
    return CustomScrollView(
      slivers: [
        if (_keywordList.isNotEmpty)
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(14, 6, 14, 0),
              padding: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(4)),
              child: Column(
                children: <Widget>[
                  // 搜索历史标题栏
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 16),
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
                          padding: const EdgeInsets.only(right: 0),
                          child: GestureDetector(
                            onTap: () {
                              _clearKeyword();
                            },
                            child: IconFont(
                              IconNames.icon_delete,
                              size: 14,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  // 搜索历史详情
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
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
    final api = BaseNetWork.instance.openapi.getFilterApi();
    try {
      Response<PackListAppModelsSchemasMarketSuggestion> resp =
          await api.suggestions(keyword: _textValue);
      if (mounted && canShowTips == true) {
        if (resp.data != null && resp.data!.code == 0) {
          var resourceList = resp.data!.data?.asList() ?? [];
          setState(() {
            _searchTipsData = resourceList;
            currentShowIndex = 2;
          });
        }
      }
    } catch (e) {
      Log.d(e);
    }
  }

  /// 回车，触发后续操作
  void _getTipsResult() {
    final key = _textFieldController.text;
    _focus?.unfocus();
    if (key.isNotEmpty) {
      _saveKey(key);
      if (!_shouldGetKeyWorkResult(key)) {
        currentShowIndex = 1;
        // 更新关键字
        _listModel.setFilterParameterWithKeyWord(key);
      }
    } else {}
  }

  /// 是否应该回传关键词
  /// key 对应的关键词
  bool _shouldGetKeyWorkResult(String key) {
    if (widget.getKeyWorkResult != null && widget.getKeyWorkResult! == true) {
      AutoRouter.of(context).pop<String>(key);
      return true;
    }
    return false;
  }
}
