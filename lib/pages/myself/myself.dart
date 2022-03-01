import 'package:badges/badges.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/buy_log.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/myself/want_tabs.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../api/api.dart';

typedef MenuCommand = void Function(BuildContext context);

// 菜单数据
class MenuMeta {
  final String name;
  final IconFont icon;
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
  late MenuMeta emptyMenu = MenuMeta(
    name: "",
    icon: IconFont(IconNames.icon_offer),
  );
  late List<MenuGroup> groupMenus = [
    MenuGroup(name: "我的购买", items: [
      MenuMeta(
        name: "等待付款",
        icon: IconFont(IconNames.icon_payment),
        command: (BuildContext context) {
          NavigatorUtils.push(context, BuyLogPageRoute(orderStatus: 1));
        },
      ),
      MenuMeta(
        name: "等待报价",
        icon: IconFont(IconNames.icon_offer),
        command: (BuildContext context) {
          NavigatorUtils.push(context, BuyLogPageRoute(orderStatus: 2));
        },
      ),
      MenuMeta(
        name: "购买记录",
        icon: IconFont(IconNames.icon_purchase),
        command: (BuildContext context) {
          NavigatorUtils.push(context, BuyLogPageRoute(orderStatus: 0));
        },
      ),
      emptyMenu
    ]),
    MenuGroup(name: "我的出售", items: [
      MenuMeta(
        name: "饰品出售",
        icon: IconFont(IconNames.icon_sell),
        command: (BuildContext context) {
          final route =
              StocksManagerPageRoute(defaultTab: StocksManagerPageTab.stocks);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: "在售管理",
        icon: IconFont(IconNames.icon_administration),
        command: (BuildContext context) {
          final route =
              StocksManagerPageRoute(defaultTab: StocksManagerPageTab.selling);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: "等待发货",
        icon: IconFont(IconNames.icon_a_waitfor),
        command: (BuildContext context) {
          final route =
              StocksManagerPageRoute(defaultTab: StocksManagerPageTab.waiting);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: "出售记录",
        icon: IconFont(IconNames.icon_record),
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.saleRecord);
        },
      ),
    ]),
    MenuGroup(name: "我的求购", items: [
      MenuMeta(
        name: "等待收货",
        icon: IconFont(IconNames.icon_receiving),
        command: (BuildContext context) {
          NavigatorUtils.pushNamed(context, RouteName.myWantRecv);
        },
      ),
      MenuMeta(
        name: "正在求购",
        icon: IconFont(IconNames.icon_a_wanttobuy),
        command: (BuildContext context) {
          final route = WantTabsPageRoute(defaultTab: WantTabsPageTab.launch);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: "求购记录",
        icon: IconFont(IconNames.icon_record_02),
        command: (BuildContext context) {
          final route = WantTabsPageRoute(defaultTab: WantTabsPageTab.log);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: "发起求购",
        icon: IconFont(IconNames.icon_a_wanttobuy_1),
        command: (BuildContext context) {
          final route = WantTabsPageRoute(defaultTab: WantTabsPageTab.recv);
          NavigatorUtils.push(context, route);
        },
      ),
    ]),
  ];
  late MenuGroup aloneGroup = MenuGroup(name: "独立菜单，不会显示标题", items: [
    MenuMeta(
      name: "steam设置",
      icon: IconFont(IconNames.icon_steam),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.steamSettings);
      },
    ),
    MenuMeta(
      name: "绑定微信",
      icon: IconFont(IconNames.icon_we_chat_1),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.wechat);
      },
    ),
    MenuMeta(
      name: "店铺设置",
      icon: IconFont(IconNames.icon_shop),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.storeSettings);
      },
    ),
    MenuMeta(
      name: "帮助中心",
      icon: IconFont(IconNames.icon_help),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.helpCenter);
      },
    ),
  ]);

  bool lockInBackground = true;
  bool notificationsEnabled = true;

  // 头像组件高度
  double avatarHeight = 100;

  // 钱包组件高度
  double walletHeight = 80;

  @override
  Widget build(BuildContext context) {
    List<Widget> components1 = [];
    List<Widget> components2 = [];
    List<Widget> components3 = [];
    List<Widget> components = [];
    groupMenus.forEach((element) {
      var title = SliverToBoxAdapter(
          child: Container(
        padding: EdgeInsets.only(left: 20, right: 20),
        color: Colors.white,
        child: buildMenuGroupTitleWidget(context: context, title: element.name),
      ));
      components2.add(title);
      var sliver = buildMenuGroupWidget(element, context: context);
      components2.add(sliver);
      var divider = SliverToBoxAdapter(child: buildDividerWidget());
      components2.add(divider);
    });

    // 配置steam设置栏信息，创建对应的Widget
    configEmptySectionData();
    components3
        .add(buildMenuGroupWidget(aloneGroup, context: context, column: 5));
    components = components1
      ..addAll(components2)
      ..addAll(components3);

    components.add(SliverToBoxAdapter(
      child: SizedBox(
        height: Dimens.gap_dp24,
      ),
    ));

    return Scaffold(
      backgroundColor: Colours.ADColor('#F3F3F5'),
      body: CustomScrollView(
        slivers: <Widget>[_buildSliverAppBar(context), ...components],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + MediaQuery.of(context).padding.top;
    double headerContentHeight = avatarHeight + walletHeight;

    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: toolBarHeight + headerContentHeight,
      actions: _buildActions(),
      elevation: 5,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: [StretchMode.zoomBackground],
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.my.backgroundPic,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                color: Colors.transparent,
                height: navHeight,
              ),
              buildBaseInfoWidget(context),
              buildWalletWidget(context)
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildActions() => <Widget>[
        IconButton(
          onPressed: () {
            NavigatorUtils.pushNamed(context, RouteName.mySettings);
          },
          icon: IconFont(
            IconNames.icon_a_setup,
            size: 17,
          ),
        ),
      ];

  // 配置底部没有标题栏的信息
  void configEmptySectionData() {
    var model = Provider.of<UserModel>(context);
    if (model.user?.verifyState != 1) {
      // 删除并添加
      // int index = aloneGroup.items.indexWhere((item) => item.name == "实名认证");
      // if (index >= 0) {
      //   aloneGroup.items.removeAt(index);
      //   aloneGroup.items.add(emptyMenu);
      // }
      // aloneGroup.items.insert(
      //     0,
      //     MenuMeta(
      //       name: "实名认证",
      //       icon: IconFont(IconNames.icon_a_realname),
      //       command: (BuildContext context) {
      //         if (model.hasUser) {
      //           NavigatorUtils.push(
      //               context, IdentificationPageRoute(params: false));
      //         } else {
      //           //去登录
      //           NavigatorUtils.pushNamed(context, RouteName.login);
      //         }
      //       },
      //     ));
    } else {
      aloneGroup.items.removeWhere((item) => item.name == "实名认证");
    }
    if (aloneGroup.items.length < 5) {
      aloneGroup.items.add(emptyMenu);
    } else if (aloneGroup.items.length > 5) {
      aloneGroup.items.removeWhere((item) => item.name == "");
    }
  }

  /// 创建用户基本信息视图。包含头像、昵称
  Widget buildBaseInfoWidget(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20),
      height: avatarHeight,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            child: Container(
              width: avatarHeight,
              height: avatarHeight,
              child: ClipOval(
                child: NetImage(
                  fit: BoxFit.cover,
                  placeholder: Assets.images.my.defaultAvatar,
                  url: model.avatar,
                ),
              ),
            ),
          ),
          SizedBox(
            width: Dimens.gap_dp15,
          ),
          Container(
            alignment: Alignment.center,
            height: avatarHeight,
            child: Visibility(
              visible: model.hasUser,
              child: Text(model.showName,
                  style: TextStyle(
                    fontSize: 25, //设置字体大小
                  )),
              replacement: ElevatedButton(
                style: ButtonStyle(
                    padding: MaterialStateProperty.all(
                      EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    ),
                    backgroundColor:
                        MaterialStateProperty.all(Color(0xFFFFBB34))),
                onPressed: () {
                  //去登录
                  NavigatorUtils.pushNamed(context, RouteName.login);
                },
                child: Text(
                  '登录 / 注册',
                  style: TextStyle(fontSize: 14, color: Color(0xFF181723)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 创建钱包相关视图
  Widget buildWalletWidget(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Container(
      height: walletHeight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              GestureDetector(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("￥" + model.allBalance,
                        strutStyle:
                            StrutStyle(leading: 0.5, forceStrutHeight: true),
                        style: TextStyle(
                          fontSize: 25, //设置字体大小
                        )),
                    Text("我的钱包",
                        style: TextStyle(
                          color: Colours.dark_text, //设置字体颜色
                          fontSize: Dimens.font_sp15, //设置字体大小
                        )),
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
                    Text("0",
                        strutStyle:
                            StrutStyle(leading: 0.5, forceStrutHeight: true),
                        style: TextStyle(
                          fontSize: 25, //设置字体大小
                        )),
                    Text("关注单品",
                        style: TextStyle(
                          color: Colours.dark_text, //设置字体颜色
                          fontSize: Dimens.font_sp15, //设置字体大小
                        )),
                  ],
                ),
                onTap: () {
                  toastInfo("功能暂未开放");
                  return;
                  NavigatorUtils.push(
                      context,
                      CollectionPageRoute(
                          collectionType: CollectionType.product));
                },
              ),
              GestureDetector(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("0",
                        strutStyle:
                            StrutStyle(leading: 0.5, forceStrutHeight: true),
                        style: TextStyle(
                          fontSize: 25, //设置字体大小
                        )),
                    Text("收藏品类",
                        style: TextStyle(
                          color: Colours.dark_text, //设置字体颜色
                          fontSize: Dimens.font_sp15, //设置字体大小
                        )),
                  ],
                ),
                onTap: () {
                  toastInfo("功能暂未开放");
                  return;
                  NavigatorUtils.push(
                      context,
                      CollectionPageRoute(
                          collectionType: CollectionType.category));
                },
              ),
            ],
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          ),
        ],
      ),
    );
  }

  /// 创建单个菜单入口视图
  Widget buildMenuItemWidget(MenuMeta menu, {required BuildContext context}) {
    return Container(
        color: Colors.white,
        child: GestureDetector(
          child: Column(
            children: [
              menu.icon,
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
        ));
  }

  /// 创建菜单组视图
  Widget buildMenuGroupWidget(MenuGroup group,
      {int column = 4, required BuildContext context}) {
    return SliverGrid.count(
      crossAxisCount: column,
      childAspectRatio: 1,
      children: group.items.map((e) {
        if (e.name == "") {
          return Container(
            color: Colors.white,
          );
        } else {
          return buildMenuItemWidget(e, context: context);
        }
      }).toList(),
    );
  }

  /// 创建菜单组标题视图
  Widget buildMenuGroupTitleWidget(
      {required BuildContext context, required String title}) {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      child: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// 创建分割线
  Widget buildDividerWidget() {
    return Divider(height: 8, color: Colors.transparent);
  }
}
