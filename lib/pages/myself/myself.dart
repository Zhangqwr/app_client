import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

typedef MenuCommand = void Function(BuildContext context);

// 菜单数据
class MenuMeta {
  final String name;
  final IconData icon;
  final MenuCommand? command;

  MenuMeta({required this.name, required this.icon, this.command = null});
}

class MenuGroup {
  final String name;
  final List<MenuMeta> items;

  MenuGroup({required this.name, required this.items});
}

class Myself extends StatefulWidget {
  Myself({Key? key}) : super(key: key);

  @override
  _MyselfState createState() => _MyselfState();
}

class _MyselfState extends State<Myself> {

  late List<MenuGroup> groupMenus = [
    MenuGroup(name: "我的购买", items: [
      MenuMeta(
        name: "等待付款",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myBuyPay);
        },
      ),
      MenuMeta(
        name: "等待报价",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myBuyOffer);
        },
      ),
      MenuMeta(
        name: "购买记录",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myBuyLog);
        },
      ),
    ]),
    MenuGroup(name: "我的出售", items: [
      MenuMeta(
        name: "饰品出售",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.mySells);
        },
      ),
      MenuMeta(
        name: "在售管理",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.mySelling);
        },
      ),
      MenuMeta(
        name: "等待发货",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.mySellSending);
        },
      ),
      MenuMeta(
        name: "出售记录",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.mySellLog);
        },
      ),
    ]),
    MenuGroup(name: "我的求购", items: [
      MenuMeta(
        name: "等待收货",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myWantRecv);
        },
      ),
      MenuMeta(
        name: "正在求购",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myWanting);
        },
      ),
      MenuMeta(
        name: "求购记录",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myWantLog);
        },
      ),
      MenuMeta(
        name: "发起求购",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myWantLaunch);
        },
      ),
    ]),
  ];
  late MenuGroup aloneGroup = MenuGroup(name: "独立菜单，不会显示标题", items: [
    MenuMeta(
      name: "steam设置",
      icon: Icons.refresh,
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.steamSettings);
      },
    ),
    MenuMeta(
      name: "绑定微信",
      icon: Icons.refresh,
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.wechat);
      },
    ),
    MenuMeta(
      name: "店铺设置",
      icon: Icons.refresh,
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.myMessages);
      },
    ),
    MenuMeta(
      name: "帮助中心",
      icon: Icons.refresh,
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.helpCenter);
      },
    ),
  ]);

  bool lockInBackground = true;
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    List<Widget> components = [
      SliverToBoxAdapter(
        child: SizedBox(
          height: Dimens.gap_dp15,
        ),
      ),
      SliverToBoxAdapter(
        child: buildBaseInfoWidget(context),
      ),
      SliverToBoxAdapter(
        child: buildWalletWidget(context),
      ),
      SliverToBoxAdapter(
          child: SizedBox(
        height: Dimens.gap_dp15,
      ))
    ];
    groupMenus.forEach((element) {
      var title = SliverToBoxAdapter(
        child: buildMenuGroupTitleWidget(context: context, title: element.name),
      );
      components.add(title);
      var sliver = buildMenuGroupWidget(element, context: context);
      components.add(sliver);
    });
    components.add(SliverToBoxAdapter(
      child: buildDividerWidget(),
    ));
    components
        .add(buildMenuGroupWidget(aloneGroup, context: context, column: 5));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.myMessages);
            },
            icon:     Badge(
              toAnimate: false,
              shape: BadgeShape.circle,
              borderRadius: BorderRadius.circular(3),
              child:const Icon(Icons.doorbell_outlined),
            ),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
        child: CustomScrollView(
          slivers: components,
        ),
      ),
    );
  }

  /// 创建用户基本信息视图。包含头像、昵称
  Widget buildBaseInfoWidget(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    if(model.user?.verifyState!=1){
      // 删除并添加
      int index = aloneGroup.items.indexWhere((item) => item.name=="实名认证");
      if(index>=0){
        aloneGroup.items.removeAt(index);
      }
      aloneGroup.items.insert(0,MenuMeta(
        name: "实名认证",
        icon: Icons.refresh,
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.identification);
        },
      ));
    }else{
      aloneGroup.items.removeWhere((item) => item.name=="实名认证");
    }
    double avatarSize = 80;
    return Container(
      height: avatarSize,
      child: Row(
        children: [
          Container(
            width: avatarSize,
            height: avatarSize,
            color: Colors.transparent,
            child: new ClipRRect(
              borderRadius: BorderRadius.circular(40), //圆角度数
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: model.showAvatar,
                    fit: BoxFit.cover,
                  ),
                ),
                child: MaterialButton(
                  color: Colors.transparent,
                  onPressed: () {},
                ),
              ),
            ),
          ),
          SizedBox(
            width: Dimens.gap_dp15,
          ),
          Text(model.showName),
        ],
      ),
    );
  }

  /// 创建钱包相关视图
  Widget buildWalletWidget(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: Dimens.gap_dp15,
          ),
          Row(
            children: [
              GestureDetector(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("￥" + model.allBalance),
                    Text("我的钱包"),
                  ],
                ),
                onTap: () {
                  NavigatorUtils.pushNamed(context, RouteName.myWallet);
                },
              ),
              GestureDetector(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("0"),
                    Text("关注单品"),
                  ],
                ),
                onTap: () {
                  NavigatorUtils.push(context, CollectionPageRoute(collectionType: CollectionType.product));
                },
              ),
              GestureDetector(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("0"),
                    Text("收藏品类"),
                  ],
                ),
                onTap: () {
                  NavigatorUtils.push(context, CollectionPageRoute(collectionType: CollectionType.category));
                },
              ),
            ],
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          ),
          SizedBox(
            height: Dimens.gap_dp15,
          ),
          buildDividerWidget()
        ],
      ),
    );
  }

  /// 创建单个菜单入口视图
  Widget buildMenuItemWidget(MenuMeta menu, {required BuildContext context}) {
    return GestureDetector(
      child: Column(
        children: [
          Icon(menu.icon),
          Text(
            menu.name,
            style: TextStyle(fontSize: 13),
          )
        ],
        mainAxisAlignment: MainAxisAlignment.center,
      ),
      onTap: () {
        if (menu.command != null) {
          menu.command!(context);
        }
      },
    );
  }

  /// 创建菜单组视图
  Widget buildMenuGroupWidget(MenuGroup group,
      {int column = 4, required BuildContext context}) {
    return SliverGrid.count(
      crossAxisCount: column,
      childAspectRatio: 1,
      children: group.items.map((e) {
        return buildMenuItemWidget(e, context: context);
      }).toList(),
    );
  }

  /// 创建菜单组标题视图
  Widget buildMenuGroupTitleWidget(
      {required BuildContext context, required String title}) {
    return Text(
      title,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  /// 创建分割线
  Widget buildDividerWidget() {
    return Divider(
      height: 1,
    );
  }
}
