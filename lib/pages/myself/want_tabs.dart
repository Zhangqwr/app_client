import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/Market.dart';
import 'package:cs2go_app/pages/market/filter.dart';
import 'package:cs2go_app/pages/market/widgets/card_list.dart';
import 'package:cs2go_app/pages/market/widgets/row_list.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/my_tab_indicator.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';


class WantTabsPage extends StatefulWidget {
  WantTabsPage({Key? key, required this.tabIndex,this.params}) : super(key: key);
  final params;
  final int tabIndex;

  @override
  _WantTabsPageState createState() => _WantTabsPageState();
}

class _WantTabsPageState extends State<WantTabsPage>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin{
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final _tabs = ['正在求购', '求购记录', '发布求购'];

  // 用于主菜单
  late TabController _tabController;
  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight = 45;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(initialIndex:widget.tabIndex,length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    super.dispose();
  }

  /// 初始化tab Menu
  /// 这个Widget 可用于bottom以及center中部菜单
  /// 可用于 [appBar]的[bottom]
  /// 可用于[body]的item
  Widget _initTabBar() {
    return Stack(alignment: Alignment.center, children: <Widget>[
      Column(
        children: [
          Container(
            child: Stack(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _initTabItem(),
                      flex: 1,
                    ),
                    Container(
                      child: GestureDetector(
                        child: IconFont(IconNames.icon_robot),
                        onTap: () {
                          showMaterialModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            builder: (context) => NestedScrollModal(),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

        ],
      )
    ]);
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initTabItem() {
    return Container(
        child: TabBar(
          indicator:
          new MyUnderlineTabIndicator(
              borderSide:BorderSide(width: 4.0,color:Colors.orangeAccent ),
              insets:EdgeInsets.only(bottom:15),
              width: 45,
              start: 60
          ),
          controller: _tabController,
          onTap: (tab) => print(tab),
          labelStyle: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          isScrollable: true,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          unselectedLabelStyle: TextStyle(fontSize:16,fontWeight: FontWeight.normal),
          tabs: _tabs.map((e) => Tab(text: e)).toList(),
        ));
  }

  /*
  创建主体列表
  */
  Widget _buildTabBarView() {
    return TabBarView(
      controller: _tabController,
      children: _tabs.map((String name) {
        return RowList(name: name);
      }).toList(),
    );
  }

  /*
  创建顶部搜索栏
  */
  Widget _buildTopSearchBarWidget() {
    return GestureDetector(
      child: Container(
        height: 45,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Expanded(
                  child: Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    // height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                    padding:
                    EdgeInsets.only(left: 10, right: 30, top: 10, bottom: 10),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.search,
                          color: Colors.red,
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Text(
                          "请输入饰品名称",
                          style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF3a3a3b),
                              fontWeight: FontWeight.w400),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  )),
              SizedBox(
                width: 10,
              ),
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(5)),
                // child: Image(
                //   width: 30,
                //   height: 30,
                //   fit: BoxFit.cover,
                //   image: NetworkImage('https://via.placeholder.com/50x50'),
                // ),
                child: NetImage(
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  url: 'https://via.placeholder.com/50x50',
                ),
              )
            ],
          ),
        ),
      ),
      onTap: () {
        print('触发搜索按钮');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Container(
          child:_initTabBar(),
        ),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    Container(),
                  ],
                ),
              ),
              SliverOverlapAbsorber(
                handle:
                NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  pinned: true,
                  forceElevated: innerBoxIsScrolled,
                  toolbarHeight: 0,
                  bottom: CustomPreferredSizeWidget(
                    child: _buildTopSearchBarWidget(),
                    height: _allTabBarHeight,
                  ),
                ),
              ),
            ];
          },
          body: _buildTabBarView(),
        ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

}
