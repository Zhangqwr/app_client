import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gradient_background.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/myself/follow_class.dart';
import 'package:cs2go_app/pages/myself/follow_market.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_waiting_deliver_page.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

typedef MenuCommand = void Function(BuildContext context);

// 菜单数据
class MenuMeta {
  final String name;
  final IconFont icon;
  final MenuCommand? command;

  MenuMeta({required this.name, required this.icon, this.command});
}

class MenuGroup {
  final String name;
  final List<MenuMeta> items;

  MenuGroup({required this.name, required this.items});
}

class Myself extends StatefulWidget {
  const Myself({Key? key}) : super(key: key);

  @override
  _MyselfState createState() => _MyselfState();
}

class _MyselfState extends State<Myself> {
  late MenuMeta emptyMenu = MenuMeta(
    name: "",
    icon: IconFont(IconNames.icon_offer),
  );
  late List<MenuGroup> groupMenus = [
    MenuGroup(name: S.of(context).mineMenuSectionTitleMyBuy, items: [
      MenuMeta(
        name: S.of(context).mineMenuItemTitleBuyOrder,
        icon: IconFont(IconNames.icon_purchase),
        command: (BuildContext context) {
          context.router.pushNamed(BuyOrderPage.routeName);
        },
      ),
      MenuMeta(
        name: S.of(context).mineMenuItemTitleMyWant,
        icon: IconFont(IconNames.icon_record_02),
        command: (BuildContext context) {
          final route = WantTabsPageRoute(defaultTab: WantTabsPageTab.launch);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: S.of(context).mineMenuItemTitleWaitReceive,
        icon: IconFont(IconNames.icon_receiving),
        command: (BuildContext context) {
          context.router.pushNamed(BuyOrderWaitingReceivePage.routeName);
        },
      ),
      // MenuMeta(
      //   name: "等待付款",
      //   icon: IconFont(IconNames.icon_payment),
      //   command: (BuildContext context) {
      //     NavigatorUtils.push(
      //         context,
      //         BuyLogPageRoute(
      //             orderBySell: false,
      //             orderFilterType: OrderStatusEnum.waitPay));
      //   },
      // ),
      // MenuMeta(
      //   name: "等待报价",
      //   icon: IconFont(IconNames.icon_offer),
      //   command: (BuildContext context) {
      //     NavigatorUtils.push(
      //         context,
      //         BuyLogPageRoute(
      //             orderBySell: false,
      //             orderFilterType: OrderStatusEnum.waitSend));
      //   },
      // ),
      emptyMenu
    ]),
    MenuGroup(name: S.of(context).mineMenuSectionTitleMySell, items: [
      MenuMeta(
        name: S.of(context).mineMenuItemTitleSellingOrder,
        icon: IconFont(IconNames.icon_record),
        command: (BuildContext context) {
          context.router.pushNamed(SellOrderPage.routeName);
        },
      ),
      // MenuMeta(
      //   name: "饰品出售",
      //   icon: IconFont(IconNames.icon_sell),
      //   command: (BuildContext context) {
      //     NavigatorUtils.push(context,
      //         StocksManagerPageRoute(defaultTab: StocksManagerPageTab.stocks));
      //   },
      // ),
      MenuMeta(
        name: S.of(context).mineMenuItemTitleSellingManage,
        icon: IconFont(IconNames.icon_administration),
        command: (BuildContext context) {
          final route =
              StocksManagerPageRoute(defaultTab: StocksManagerPageTab.selling);
          NavigatorUtils.push(context, route);
        },
      ),
      MenuMeta(
        name: S.of(context).mineMenuItemTitleWaitSend,
        icon: IconFont(IconNames.icon_a_waitfor),
        command: (BuildContext context) {
          context.router.pushNamed(SellOrderWaitingDeliverPage.routeName);
        },
      ),
      emptyMenu,
    ]),
    // MenuGroup(name: "我的求购", items: [
    //   MenuMeta(
    //     name: "正在求购",
    //     icon: IconFont(IconNames.icon_a_wanttobuy),
    //     command: (BuildContext context) {
    //       NavigatorUtils.push(
    //           context, WantTabsPageRoute(defaultTab: WantTabsPageTab.launch));
    //     },
    //   ),
    //   MenuMeta(
    //     name: "发起求购",
    //     icon: IconFont(IconNames.icon_a_wanttobuy_1),
    //     command: (BuildContext context) {
    //       final route = WantTabsPageRoute(defaultTab: WantTabsPageTab.recv);
    //       NavigatorUtils.push(context, route);
    //     },
    //   ),
    // ]),
  ];
  late MenuGroup aloneGroup = MenuGroup(name: "独立菜单，不会显示标题", items: [
    MenuMeta(
      name: S.of(context).mineMenuItemTitleSteamSet,
      icon: IconFont(IconNames.icon_steam),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.steamSettings);
      },
    ),
    // MenuMeta(
    //   name: "绑定微信",
    //   icon: IconFont(IconNames.icon_we_chat_1),
    //   command: (BuildContext context) {
    //     NavigatorUtils.pushNamed(context, RouteName.wechat);
    //   },
    // ),

    MenuMeta(
      name: S.of(context).mineMenuItemTitleShopSet,
      icon: IconFont(IconNames.icon_shop),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.storeSettings);
      },
    ),
    MenuMeta(
      name: S.of(context).mineMenuItemTitleHelpCenter,
      icon: IconFont(IconNames.icon_help),
      command: (BuildContext context) {
        NavigatorUtils.pushNamed(context, RouteName.helpCenter);
      },
    ),
    emptyMenu
  ]);

  bool lockInBackground = true;
  bool notificationsEnabled = true;

  // 头像组件高度
  double avatarHeight = 57;

  // 钱包组件高度
  double walletHeight = 80;

  @override
  Widget build(BuildContext context) {
    List<Widget> components1 = [];
    List<Widget> components2 = [];
    List<Widget> components3 = [];
    List<Widget> components = [];

    for (var element in groupMenus) {
      var title = SliverToBoxAdapter(
        child: Container(
          padding: const EdgeInsets.only(left: 20, right: 20),
          color: Colors.white,
          child:
              buildMenuGroupTitleWidget(context: context, title: element.name),
        ),
      );
      components2.add(title);
      var sliver = buildMenuGroupWidget(element, context: context);
      components2.add(sliver);
      var divider = SliverToBoxAdapter(child: buildDividerWidget());
      components2.add(divider);
    }

    // 配置steam设置栏信息，创建对应的Widget
    configEmptySectionData();
    components3
        .add(buildMenuGroupWidget(aloneGroup, context: context, column: 5));
    components = components1
      ..addAll(components2)
      ..addAll(components3);

    components.add(const SliverToBoxAdapter(
      child: SizedBox(
        height: Dimens.gap24,
      ),
    ));

    return GradientBackground(
      child: Scaffold(
        backgroundColor: AppColors.fromHex('#F3F3F5'),
        body: CustomScrollView(
          slivers: <Widget>[_buildSliverAppBar(context), ...components],
        ),
      ),
      leftTopColor: const Color(0xffecf1ff),
      rightBottomColor: const Color(0xfffcf2ff),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + duPaddingTop(context);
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
        stretchModes: const [StretchMode.zoomBackground],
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
            size: 18,
          ),
        ),
        buildAppBarActionBtnMessage(context),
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
      padding: const EdgeInsets.only(left: 20, right: 20),
      height: avatarHeight,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            child: SizedBox(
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
          const SizedBox(
            width: Dimens.gap15,
          ),
          Container(
            alignment: Alignment.center,
            height: avatarHeight,
            child: Visibility(
              visible: model.hasUser,
              child: Text(
                model.showName,
                style: const TextStyle(
                    fontSize: Dimens.font16, fontWeight: FontWeight.bold),
              ),
              replacement: ElevatedButton(
                style: ButtonStyle(
                    padding: MaterialStateProperty.all(
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    ),
                    backgroundColor:
                        MaterialStateProperty.all(const Color(0xFFFFBB34))),
                onPressed: () {
                  //去登录
                  NavigatorUtils.pushNamed(context, RouteName.login);
                },
                child: const Text(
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
    return Consumer3<UserModel, FollowMarketIdsModel, FollowClassIdsModel>(
      builder:
          (BuildContext context, user, marketIds, classIds, Widget? child) {
        return SizedBox(
          height: walletHeight,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildWalletItem(
                title: "￥" + user.allBalance,
                subtitle: S.of(context).mineMenuItemTitleWallet,
                onTap: () {
                  NavigatorUtils.pushNamed(context, RouteName.myWallet);
                },
              ),
              _buildWalletItem(
                title: '${marketIds.list.length}',
                subtitle: S.of(context).mineMenuItemTitleCollectItem,
                onTap: () {
                  NavigatorUtils.push(
                      context,
                      CollectionPageRoute(
                          collectionType: CollectionType.product));
                },
              ),
              _buildWalletItem(
                title: '${classIds.list.length}',
                subtitle: S.of(context).mineMenuItemTitleCollectClass,
                onTap: () {
                  NavigatorUtils.push(
                      context,
                      CollectionPageRoute(
                          collectionType: CollectionType.category));
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWalletItem(
      {required String title,
      required String subtitle,
      required GestureTapCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: Dimens.font18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                color: AppColors.darkText, //设置字体颜色
                fontSize: Dimens.font12, //设置字体大小
              ),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  /// 创建单个菜单入口视图
  Widget buildMenuItemWidget(MenuMeta menu, {required BuildContext context}) {
    return Container(
        color: Colors.white,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          child: Column(
            children: [
              menu.icon,
              const SizedBox(
                height: Dimens.gap8,
              ),
              Text(
                menu.name,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.color333,
                ),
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
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// 创建分割线
  Widget buildDividerWidget() {
    return const Divider(height: 8, color: Colors.transparent);
  }
}
