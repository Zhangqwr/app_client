import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gradient_background.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/buy/buy_sell.dart';
import 'package:cs2go_app/pages/demo/demo_page.dart';
import 'package:cs2go_app/pages/home/home.dart';
import 'package:cs2go_app/pages/market/shopping_mall.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class _TabBarData {
  final String title;
  final String? image;
  final String? selectedImage;
  final IconFont? icon;
  final IconFont? selectedIcon;
  final Widget body;

  _TabBarData(
      {required this.title,
      this.image,
      this.selectedImage,
      this.icon,
      this.selectedIcon,
      required this.body});
}

class AppMain extends StatefulWidget {
  /// 初始化显示的索引。默认0
  final int initIndex;

  const AppMain({
    Key? key,
    this.initIndex = 0,
  }) : super(key: key);

  @override
  _AppMainState createState() => _AppMainState();
}

class _AppMainState extends State<AppMain> {
  // @override
  // bool get wantKeepAlive => true;

  // app主页底部bar
  final List<_TabBarData> appBottomBar = [
    _TabBarData(
        title: '首页',
        icon: IconFont(IconNames.icon_home_02),
        selectedIcon: IconFont(IconNames.icon_home_01),
        body: const HomePage()),
    _TabBarData(
        title: '商城',
        icon: IconFont(IconNames.icon_shopping_02),
        selectedIcon: IconFont(IconNames.icon_shopping_01),
        body: const ShoppingMall()),
    _TabBarData(
        title: '组件',
        icon: IconFont(IconNames.icon_all),
        selectedIcon: IconFont(IconNames.icon_all),
        body: const DemoPage()),
    _TabBarData(
        title: '买/卖',
        icon: IconFont(IconNames.icon_business_02),
        selectedIcon: IconFont(IconNames.icon_business_01),
        body: const BuySell()),
    _TabBarData(
        title: '我的',
        icon: IconFont(IconNames.icon_my_02),
        selectedIcon: IconFont(IconNames.icon_my_01),
        body: const Myself()),
  ];

  @override
  void initState() {
    super.initState();

    // TODO: 需要获取用户登录状态、如果登录了更新用户信息、更新关注单品列表、收藏分类列表等、有没有需要提醒的事项
    Provider.of<UserModel>(context, listen: false).updateUserRelationData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /*
  TabBar 按钮点击回调
   */
  void onTap(int index) {
    if (index > 3) {
      Provider.of<UserModel>(context, listen: false).refreshUserInfo();

      Provider.of<UserModel>(context, listen: false).updateUserRelationData();
    }

    var model = Provider.of<GlobalStore>(context, listen: false);
    model.tabBarPageController.jumpToPage(index);
  }

  /// PageController切换回调，更新TabBar选中状态
  void onPageChanged(int index) {
    var model = Provider.of<GlobalStore>(context, listen: false);
    model.setTabBarCurrentIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<GlobalStore, UserModel>(
        builder: (context, globalStore, currentUser, child) {
      return ColorFiltered(
          colorFilter: ColorFilter.mode(
            globalStore.getGrayTheme
                ? const Color(0xff757575)
                : Colors.transparent,
            BlendMode.color,
          ),
          child: GradientBackground(
            child: Theme(
              data: Theme.of(context).copyWith(
                scaffoldBackgroundColor: Colors.transparent,
              ),
              child: Scaffold(
                  body: PageView(
                    controller: globalStore.tabBarPageController,
                    onPageChanged: onPageChanged,
                    children: bodyWidget(),
                    physics: const NeverScrollableScrollPhysics(), // 禁止滑动
                  ),

                  // 底部栏
                  bottomNavigationBar: Container(
                    color: Colors.transparent,
                    child: ClipRRect(
                      clipBehavior: Clip.hardEdge,
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20.0),
                          topRight: Radius.circular(20.0)),
                      child: Container(
                        color: Colors.transparent,
                        child: BottomNavigationBar(
                          type: BottomNavigationBarType.fixed,
                          currentIndex: globalStore.tabBarCurrentIndex,
                          // 当前页
                          elevation: 5.0,
                          selectedFontSize: 12,
                          // 选中的字体大小 TODO: 自适应
                          unselectedFontSize: 12,
                          // 未选中的字体大小
                          selectedItemColor: AppColors.selectedText,
                          unselectedItemColor: AppColors.unselectedText,
                          onTap: onTap,
                          items: _generateBottomBars(), // 底部菜单导航
                        ),
                      ),
                    ),
                  )),
            ),
            leftTopColor: const Color(0xffecf1ff),
            rightBottomColor: const Color(0xfffcf2ff),
          ));
    });
  }

  /// tab视图内容区域
  List<Widget> bodyWidget() {
    try {
      return appBottomBar.map((itemData) => itemData.body).toList();
    } catch (e) {
      throw Exception('appBottomBar变量缺少body参数，errorMsg:$e');
    }
  }

  /// 生成底部菜单导航
  List<BottomNavigationBarItem> _generateBottomBars() {
    try {
      return appBottomBar.map<BottomNavigationBarItem>((itemData) {
        return BottomNavigationBarItem(
          icon: itemData.icon!,
          // Image.asset(itemData.image, width: 44.sp, height: 44.sp),
          activeIcon: itemData.selectedIcon!,
          // Image.asset(itemData.selectedImage, width: 44.sp, height: 44.sp),
          label: itemData.title,
          backgroundColor: AppColors.barBackground,
        );
      }).toList();
    } catch (e) {
      throw Exception('appBottomBar数据缺少参数、或字段类型不匹配, errorMsg:$e');
    }
  }
}
