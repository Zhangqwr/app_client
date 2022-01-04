import 'package:app_client/models/view_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_client/pages/components/sliverAppBarDelegate.dart';

class Market extends StatefulWidget {
  Market({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _MarketState createState() => _MarketState();
}

class _MarketState extends State<Market>
    with AutomaticKeepAliveClientMixin, SingleTickerProviderStateMixin {
  final _tabs = ['风神传', '封妖志', "幻将录", "永恒传说", '封妖志', "幻将录", "永恒传说"];
  late TabController _tabController;

  final double _searchBarHeight = 60;

  // 整个AppBar展开高度
  late double _allHeight;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('初始化商城页面');
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    _allHeight = _searchBarHeight;
    return Consumer<UserModel>(builder: (context, model, child) {
      return Scaffold(
        appBar: AppBar(
          title: Text("饰品交易"),
          centerTitle: true,
          leading: GestureDetector(
            child: Container(
              padding: EdgeInsets.all(4),
              child: ClipOval(
                child: FadeInImage(
                  fit: BoxFit.cover,
                  placeholder: AssetImage("asset/images/tab/my_fill.png"),
                  image: NetworkImage(model.avatar),
                ),
              ),
            ),
            onTap: () {
              print("点击头像");
            },
          ),
          actions: <Widget>[
            MsgIconWithBadge(),
            IconButton(
                icon: new Icon(Icons.search), tooltip: '搜索', onPressed: () {})
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverOverlapAbsorber(
                handle:
                    NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  automaticallyImplyLeading: false,
                  forceElevated: innerBoxIsScrolled,
                  collapsedHeight: _allHeight,
                  expandedHeight: _allHeight,
                  toolbarHeight: 0,
                  // bottom: PreferredSize(
                  //   child: Container(),
                  //   preferredSize: Size.fromHeight(10),
                  // ),
                  // 延展空间
                  flexibleSpace: Column(
                    children: [_buildTopSearchBarWidget()],
                  ),
                ),
              ),
              SliverPersistentHeader(
                delegate: SliverAppBarDelegate(
                  minHeight: 50, //收起的高度
                  maxHeight: 50, //展开的最大高度
                  child: _initTabBar(),
                ),
                pinned: true,
              ),
            ];
          },
          body: _buildTabBarView(),
        ),
      );
    });
  }

  /*
  创建顶部搜索栏
  */
  Widget _buildTopSearchBarWidget() {
    return GestureDetector(
      child: Container(
        height: _searchBarHeight,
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
                child: Image(
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      'https://lupic.cdn.bcebos.com/20210629/1629172_14.jpg'),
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

  /// 初始化tab Menu
  /// 这个Widget 可用于bottom以及center中部菜单
  /// 可用于 [appBar]的[bottom]
  /// 可用于[body]的item
  Widget _initTabBar() {
    TabBar tabBar = _initTabItem();
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          color: Colors.orange,
        ),
        tabBar,
      ],
    );
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  TabBar _initTabItem() {
    return TabBar(
      controller: _tabController,
      onTap: (tab) => print(tab),
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      labelColor: Colors.blue,
      indicatorWeight: 3,
      indicatorPadding: EdgeInsets.symmetric(horizontal: 10),
      unselectedLabelColor: Colors.grey,
      indicatorColor: Colors.orangeAccent,
      tabs: _tabs.map((e) => Tab(text: e)).toList(),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: _tabController,
      children: _tabs.map((String name) {
        return SafeArea(
          top: false,
          bottom: false,
          child: Builder(
            builder: (BuildContext context) {
              return CustomScrollView(
                key: PageStorageKey<String>(name),
                slivers: <Widget>[
                  SliverOverlapInjector(
                    handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                        context),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(8.0),
                    sliver: SliverFixedExtentList(
                      itemExtent: 48.0,
                      delegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index) {
                          return ListTile(
                            title: Text('《$name》 第 $index章'),
                          );
                        },
                        childCount: 50,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      }).toList(),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

/*
未读消息按钮
 */
class MsgIconWithBadge extends StatelessWidget {
  int counter = 8;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
          child: Stack(
        children: <Widget>[
          IconButton(
              icon: Icon(
                Icons.business_center,
                color: Color(0xFF3a3737),
              ),
              onPressed: () {}),
          counter != 0
              ? Positioned(
                  right: 11,
                  top: 11,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      '$counter',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : Container()
        ],
      )),
    );
  }
}
