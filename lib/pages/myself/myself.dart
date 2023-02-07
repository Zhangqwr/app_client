import 'package:auto_route/auto_route.dart';
import 'package:badges/badges.dart' as VendorUI;
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/follow_class_ids_model.dart';
import 'package:cs2go_app/models/follow_market_ids_model.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/routes/routes_order.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/routes/routes_wallet.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

typedef MenuCommand = void Function(BuildContext context);

/// 特殊菜单枚举（用来标识需要特殊处理的菜单）
enum MenuSpecialMeta {
  /// Steam设置
  steamSet,

  /// 店铺设置
  shopSet,
}

/// 个人中心菜单单个Model
class MenuMeta {
  final String name;
  final AssetGenImage icon;
  final MenuCommand? command;

  // 需要特殊处理的菜单，需要标识
  final MenuSpecialMeta? specialMeta;
  // 未读数
  final String? badgeText;

  MenuMeta({
    required this.name,
    required this.icon,
    this.command,
    this.specialMeta,
    this.badgeText,
  });
}

/// 个人中心菜单分组Model
class MenuGroup {
  final String name;

  /// 分组菜单列数
  final int columnNumber;
  final List<MenuMeta> items;

  MenuGroup(
      {required this.name, required this.columnNumber, required this.items});
}

class Myself extends StatefulWidget {
  const Myself({Key? key}) : super(key: key);

  @override
  _MyselfState createState() => _MyselfState();
}

class _MyselfState extends State<Myself> {
  // 头像组件高度
  double avatarHeight = 85;

  // 钱包组件高度
  double walletHeight = 70;
  UserModel model = UserModel();

  @override
  void initState() {
    super.initState();
    setState(() {
      model = context.read<UserModel>();
    });
    defaultUserModel.updateAccountStatic();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<UserModel?>(
        builder: (context, model, child) {
          return CustomScrollView(
            slivers: <Widget>[
              _buildSliverAppBar(context),
              ...buildAllComponents()
            ],
          );
        },
      ),
    );
  }

  /// 创建头部组件
  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + duPaddingTop(context);
    double headerContentHeight = avatarHeight + walletHeight;

    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: toolBarHeight + headerContentHeight,
      actions: [
        buildAppBarActionSet(context),
        const SizedBox(
          width: 5,
        ),
        buildAppBarActionBtnMessage(context),
      ],
      elevation: 5,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: const [StretchMode.zoomBackground],
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFFDFCF), Color(0xFFF6F7FA)]),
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

  /// 创建全部菜单
  List<Widget> buildAllComponents() {
    List<Widget> components = [];
    List<MenuGroup> menus = groupMenus();
    for (int i = 0; i < menus.length; i++) {
      final element = menus[i];
      if (element.items.isEmpty) {
        continue;
      }
      List<Widget> sectionList = [];
      // 添加标题
      if (element.name.isNotEmpty) {
        sectionList.add(
            buildMenuGroupTitleWidget(context: context, title: element.name));
      }
      sectionList.add(const SizedBox(
        height: 5,
      ));
      // 添加菜单
      final itemWidth =
          MediaQuery.of(context).size.width / element.columnNumber;
      List<List<Widget>> sectionGroupList = [];

      for (int i = 0; i < element.items.length; i++) {
        final item = element.items[i];
        // 取整，划分行
        final y = i ~/ element.columnNumber; // 010101

        if (sectionGroupList.length <= y) {
          sectionGroupList.add([]);
        }
        final sectionItemList = sectionGroupList[y];
        sectionItemList.add(SizedBox(
          width: itemWidth,
          child: buildMenuItemWidget(item, context: context),
        ));
      }

      for (var sectionItemList in sectionGroupList) {
        sectionList.add(Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: sectionItemList));
      }

      sectionList.add(const SizedBox(
        height: 20,
      ));

      components.add(SliverToBoxAdapter(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: sectionList,
          ),
        ),
      ));

      // 添加分割线
      components.add(SliverToBoxAdapter(
        child: Container(
          height: 8,
          color: Colors.transparent,
        ),
      ));
    }
    return components;
  }

  /// 创建用户基本信息视图。包含头像、昵称
  Widget buildBaseInfoWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: avatarHeight,
      child: Row(
        children: [
          Expanded(
            child: Visibility(
              visible: model.hasUser,
              // 未登录视图
              replacement: Column(
                children: [
                  Gaps.vGap10,
                  Row(
                    children: [
                      BtnCustomWidget(
                        title: S.current.loginOrRegister,
                        titleColor: AppColors.colorFFF,
                        titleSize: 12,
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 10),
                        onPressed: () {
                          //去登录
                          NavigatorUtils.pushNamed(
                              context, LoginRouteNames.login);
                        },
                      )
                    ],
                  )
                ],
              ),
              // 已登录视图
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gaps.vGap10,
                  Text(
                    model.showName,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: Dimens.font18, fontWeight: FontWeight.bold),
                  ),
                  Gaps.vGap5,
                  CustomGestureDetector(
                    onTap: () {
                      NavigatorUtils.pushNamed(
                              context, WalletRouteNames.myWallet)
                          .then((value) {
                        defaultUserModel.refreshUserInfo();
                        setState(() {
                          model = context.read<UserModel>();
                        });
                      });
                    },
                    child: Row(
                      children: [
                        Text(
                          model.allBalance.insertSymbolAtStart(),
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 19),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 2),
                          decoration: const BoxDecoration(
                            color: AppColors.color000,
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                          ),
                          child: Text(
                            S.current.walletOrderRecharge,
                            style: TextStyle(
                                color: AppColors.fromHex('0xFE9B32'),
                                fontSize: 14),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(
            width: Dimens.gap15,
          ),
          GestureDetector(
            onTap: () {
              NavigatorUtils.pushNamed(context, SettingRouteNames.mySetting);
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(avatarHeight)),
                border: Border.all(color: const Color(0x66FFFFFF), width: 5),
              ),
              width: avatarHeight,
              height: avatarHeight,
              child: ClipOval(
                child: NetImage(
                  fit: BoxFit.cover,
                  placeholder: Assets.images.my.defaultAvatar.toImageProvider,
                  url: model.avatar,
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
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          height: walletHeight,
          child: Row(
            // mainAxisSize: MainAxisSize.max,
            // crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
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
              const SizedBox(
                width: 50,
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

  List<MenuGroup> groupMenus() {
    return [
      // 我的购买
      // 角标数：
      // 购买订单：待支付、待发起报价、待回应报价（求购）
      // 我的求购：无
      // 待收货：全部
      // 出售订单：待当前用户发货
      // 待发货：全部
      MenuGroup(
          name: S.of(context).mineMenuSectionTitleMyBuy,
          columnNumber: 4,
          items: [
            // 购买订单
            MenuMeta(
              name: S.of(context).mineMenuItemTitleBuyOrder,
              badgeText: (model.hasUser &&
                      model.accountStatic?.sendBuyOrder != null &&
                      model.accountStatic!.sendBuyOrder! > 0)
                  ? model.accountStatic?.sendBuyOrder.toString()
                  : '0',
              icon: Assets.images.my.iconMenuBuyOrder,
              command: (BuildContext context) {
                context.router
                    .pushNamed(OrderRoutesName.buyOrder)
                    .then((value) {
                  defaultUserModel.updateAccountStatic();
                });
              },
            ),
            // 我的求购
            MenuMeta(
              name: S.of(context).mineMenuItemTitleMyWant,
              badgeText: 0.toString(),
              icon: Assets.images.my.iconMenuMineWant,
              command: (BuildContext context) {
                final route =
                    WantTabsPageRoute(defaultTab: WantTabsPageTab.launch);
                NavigatorUtils.push(context, route);
              },
            ),
            // 待收货
            MenuMeta(
              name: S.of(context).mineMenuItemTitleWaitReceive,
              badgeText: (model.hasUser &&
                      model.accountStatic?.recvOrder != null &&
                      model.accountStatic!.recvOrder! > 0)
                  ? model.accountStatic?.recvOrder.toString()
                  : '0',
              icon: Assets.images.my.iconMenuWaitReceive,
              command: (BuildContext context) {
                context.router
                    .pushNamed(OrderRoutesName.buyOrderWaitingReceive)
                    .then((value) {
                  defaultUserModel.updateAccountStatic();
                });
              },
            ),
          ]),
      // 我的出售
      MenuGroup(
          name: S.of(context).mineMenuSectionTitleMySell,
          columnNumber: 4,
          items: [
            // 出售订单
            MenuMeta(
              name: S.of(context).mineMenuItemTitleSellingOrder,
              badgeText: ((model.hasUser &&
                          model.accountStatic?.guard != null &&
                          model.accountStatic!.guard! > 0) ||
                      (model.hasUser &&
                          model.accountStatic?.sendOrder != null &&
                          model.accountStatic!.sendOrder! > 0))
                  ? ((model.accountStatic?.guard ?? 0) +
                          (model.accountStatic?.sendOrder ?? 0))
                      .toString()
                  : '0',
              icon: Assets.images.my.iconMenuSellOrder,
              command: (BuildContext context) {
                context.router
                    .pushNamed(OrderRoutesName.sellOrder)
                    .then((value) {
                  defaultUserModel.updateAccountStatic();
                });
              },
            ),
            // 待发货
            MenuMeta(
              name: S.of(context).mineMenuItemTitleWaitSend,
              badgeText: (model.hasUser &&
                      model.accountStatic?.sendOrder != null &&
                      model.accountStatic!.sendOrder! > 0)
                  ? model.accountStatic?.sendOrder.toString()
                  : '0',
              icon: Assets.images.my.iconMenuWaitSend,
              command: (BuildContext context) {
                context.router
                    .pushNamed(OrderRoutesName.sellOrderWaitingDeliver)
                    .then((value) {
                  defaultUserModel.updateAccountStatic();
                });
              },
            ),
          ]),
      // 底部没有标题项的设置
      MenuGroup(name: "", columnNumber: 4, items: [
        // Steam 设置
        MenuMeta(
          name: S.of(context).mineMenuItemTitleSteamSet,
          icon: model.verifyState,
          specialMeta: MenuSpecialMeta.steamSet,
        ),
        // 店铺设置
        MenuMeta(
          name: S.of(context).mineMenuItemTitleShopSet,
          icon: model.stateOfTheStoreIcon,
          specialMeta: MenuSpecialMeta.shopSet,
        ),
        // 商家中心
        // MenuMeta(
        //   name: S.of(context).mineMenuItemTitleMerchantSet,
        //   icon: Assets.images.my.iconMenuMerchan,
        //   command: (BuildContext context) {
        //     NavigatorUtils.push(
        //         context, MerchantPageRoute());
        //   },
        // ),
        /// 兑换中心
        MenuMeta(
          name: S.current.redeemCode,
          icon: Assets.images.my.iconMenuExchange,
          command: (BuildContext context) {
            NavigatorUtils.push(context, ExchangeCodePageRoute());
          },
        ),
        // 帮助中心
        MenuMeta(
          name: S.of(context).mineMenuItemTitleHelpCenter,
          icon: Assets.images.my.iconMenuHelp,
          command: (BuildContext context) {
            NavigatorUtils.turnToHelpCenter(context);
          },
        ),
        // 在线客服
        MenuMeta(
          name: S.of(context).onlineCustomerService,
          icon: Assets.images.my.customerserviceIcon,
          command: (BuildContext context) {
            NavigatorUtils.push(context, CustomerServiceCenterRoute());
          },
        ),
      ]),
      // MenuGroup(name: "", columnNumber: 4, items: [
      //   // 在线客服
      //   MenuMeta(
      //     name: S.of(context).onlineCustomerService,
      //     icon: Assets.images.my.customerserviceIcon,
      //     command: (BuildContext context) {
      //       NavigatorUtils.push(context, CustomerServiceCenterRoute());
      //     },
      //   ),
      // ])
    ];
  }

  Widget _buildWalletItem(
      {required String title,
      required String subtitle,
      required GestureTapCallback onTap}) {
    return CustomGestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: Dimens.font18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Gaps.vGap5,
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.color666, //设置字体颜色
              fontSize: Dimens.font12, //设置字体大小
            ),
          ),
        ],
      ),
    );
  }

  /// 创建菜单组标题视图
  Widget buildMenuGroupTitleWidget(
      {required BuildContext context, required String title}) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 16),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 13,
            color: AppColors.color333,
            fontWeight: FontWeight.bold),
      ),
    );
  }

  MenuMeta transformMenuMeta(MenuMeta menu) {
    MenuMeta realMenu = menu;
    final specialMeta = menu.specialMeta;
    if (specialMeta != null) {
      switch (specialMeta) {
        // Steam 设置
        case MenuSpecialMeta.steamSet:
          realMenu = MenuMeta(
            name: S.of(context).mineMenuItemTitleSteamSet,
            icon: model.verifyState,
            command: (BuildContext context) {
              NavigatorUtils.push(context, const SteamSettingPageRoute())
                  .then((value) {
                defaultUserModel.refreshUserInfo();
                setState(() {
                  model = context.read<UserModel>();
                });
              });
            },
          );
          break;
        // 店铺设置
        case MenuSpecialMeta.shopSet:
          realMenu = MenuMeta(
            name: S.of(context).mineMenuItemTitleShopSet,
            icon: model.stateOfTheStoreIcon,
            command: (BuildContext context) {
              NavigatorUtils.push(context,
                      ShopSettingPageRoute(fromPage: PageNameEnum.mySelf))
                  .then((value) {
                // getStaticData();
              });
            },
          );
          break;
      }
    }
    // MenuMeta(
    //   name: S.of(context).mineMenuItemTitleSteamSet,
    //   icon: Assets.images.my.iconMenuSteamSet,
    //   command: (BuildContext context) {
    //     NavigatorUtils.pushNamed(context, RouteName.steamSetting);
    //   },
    // ),
    // MenuMeta(
    //   name: S.of(context).mineMenuItemTitleShopSet,
    //   icon: Assets.images.my.iconMenuShopSet,
    //   command: (BuildContext context) {
    //     NavigatorUtils.push(
    //         context, ShopSettingPageRoute(fromPage: PageNameEnum.mySelf));
    //   },
    // ),
    return realMenu;
  }

  /// 创建单个菜单入口视图
  Widget buildMenuItemWidget(MenuMeta menu, {required BuildContext context}) {
    final realMenu = transformMenuMeta(menu);
    bool showBadge = realMenu.badgeText != null &&
        realMenu.badgeText != "" &&
        realMenu.badgeText != "0";
    return CustomGestureDetector(
      child: Container(
        constraints: BoxConstraints(minHeight: 75),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                if (realMenu.command != null) {
                  realMenu.command!(context);
                }
              },
              icon: VendorUI.Badge(
                showBadge: showBadge,
                toAnimate: false,
                shape: VendorUI.BadgeShape.circle,
                position: VendorUI.BadgePosition.topEnd(top: -12, end: -5),
                elevation: 0,
                // position: BadgePosition.topEnd(top: -12, end: -20),
                padding: const EdgeInsets.all(3),
                badgeContent: Text(
                  realMenu.badgeText ?? "",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold),
                ),
                child: Image(
                  width: 24.0,
                  height: 24.0,
                  image: realMenu.icon.toImageProvider,
                ),
              ),
            ),
            Text(
              realMenu.name,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.color333,
              ),
            )
          ],
        ),
      ),
    );
  }

  // 统计信息
  // Future<OrderStatics?> getStatic() async {
  //   try {
  //     Response<PackOrderStatics> resp =
  //         await BaseNetWork.instance.openapi.getMeApi().orderStatics();
  //     if (resp.statusCode == 200 && resp.data!.code == 0) {
  //       return resp.data!.data ?? null;
  //     }
  //   } catch (_) {}
  //   return null;
  // }

  // 店铺状态
  // Future<Seller> _getSellerInfo() async {
  //   try {
  //     Response<PackSeller> resp =
  //     await BaseNetWork.instance.openapi.getMeApi().mySeller();
  //     if (resp.statusCode == 200 && resp.data!.code == 0) {
  //       final result = resp.data!.data!;
  //       return result;
  //     }
  //     throw resp.data!.msg!;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // 获取用户统计信息
  // Future<void> getStaticData() async {
  //   await Future.wait([getStatic()]).then((value) {
  //     try {
  //       // 解析统计信息
  //       final staticResp = value[0];
  //
  //       // 店铺数据
  //       // final storeTheData = value[1] as Seller;
  //       // null 代表请求失败（包括网络错误及服务器错误）
  //       if (staticResp != null) {
  //         setState(() {
  //           accountStatic = staticResp;
  //         });
  //       }
  //       // defaultUserModel.updateStateOfTheStore(storeTheData.state);
  //     } catch (e) {
  //       Log.e(e);
  //     }
  //   });
  //   return;
  // }
}
