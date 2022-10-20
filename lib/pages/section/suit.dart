import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/section/widgets/section_header.dart';
import 'package:cs2go_app/pages/section/widgets/suit_list_view.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/string_util.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 套装推荐页面
class SuitPage extends StatefulWidget {
  const SuitPage({Key? key}) : super(key: key);

  @override
  _SuitPageState createState() => _SuitPageState();
}

class _SuitPageState extends State<SuitPage>
    with
        AutomaticKeepAliveClientMixin,
        TickerProviderStateMixin,
        CommonFilterMixin,
        UserObserverMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  // 整个AppBar展开高度
  late double _allHeight;

  // 负责主体列表数据及刷新
  late SuitDataListModel _listModel;
  GoodsFilterListView? _contentList;

  @override
  onUserLogin(LoginData user) {
    _calculation = _initPageData();
  }

  @override
  void initState() {
    super.initState();
    _listModel = SuitDataListModel(pageName: currentPageName());
    _listModel.belongToCommonFilter = true;

    _calculation = _initPageData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Selector<SystemMessageProvider, SmallHornDataModel?>(
        selector: (_, systemMessage) => systemMessage.smallHornMarket,
        builder: (_, smallHornData, child) {
          return Consumer<UserModel>(builder: (context, model, child) {
            return Scaffold(
                body: FutureBuilder(
              future: _calculation,
              builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                if (snapshot.connectionState == ConnectionState.none ||
                    snapshot.connectionState == ConnectionState.waiting) {
                  return showPlaceholderLoading(context: context);
                } else {
                  if (snapshot.hasError) {
                    return _showInitErrorWidget(snapshot.error);
                  } else {
                    final imageHeight =
                        MediaQuery.of(context).size.width * (208.0 / 375.0);
                    // 计算顶部内容区域高度
                    _allHeight = imageHeight;
                    return Stack(
                      children: [
                        NestedScrollView(
                          headerSliverBuilder:
                              (BuildContext context, bool innerBoxIsScrolled) =>
                                  [
                            SliverPersistentHeader(
                              pinned: true,
                              delegate: SectionHeader(
                                recommendSection: true,
                                title: strToI10n('recommendSection'),
                                collapsedHeight:
                                    MediaQuery.of(context).padding.top +
                                        navBarHeight(context),
                                expandedHeight: _allHeight,
                                imagePaddingBottom: 0,
                                paddingTop: 0,
                                backgroundImg: Assets.images.section
                                    .recommendPic.toImageProvider,
                              ),
                            )
                          ],
                          body: _buildTabBarView(),
                        )
                      ],
                    );
                  }
                }
              },
            ));
          });
        });
  }

  Future<void> _initPageData() async {}

  /**
   * 展示加载错误的Widget
   * error 错误信息
   */
  Widget _showInitErrorWidget(Object? error) {
    String? errorTitle;
    if (error != null && error is ErrorCustomInit) {
      final realError = error;
      errorTitle = realError.message;
    }
    return showPlaceholderError(
        context: context,
        showText: errorTitle,
        onTap: () {
          setState(() {
            _calculation = _initPageData();
          });
        });
  }

  /// 创建主体列表
  Widget _buildTabBarView() {
    if (_contentList == null) {
      _contentList = GoodsFilterListView(
        model: _listModel,
        paddingTap: 8,
      );
    }
    return _contentList!;
  }

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {}

  @override
  bool get wantKeepAlive => true;

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.marketHome;
  }
}
