import 'package:cs2go_app/constants/GradientBackground.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/buy/buy_sell.dart';
import 'package:cs2go_app/pages/demo/demo_page.dart';
import 'package:cs2go_app/pages/home/home.dart';
import 'package:cs2go_app/pages/market/shopping_mall.dart';
import 'package:cs2go_app/pages/myself/follow_class.dart';
import 'package:cs2go_app/pages/myself/follow_market.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/global.p.dart';
import '../../routes/routeName.dart';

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
  final params;

  AppMain({
    Key? key,
    this.params,
  }) : super(key: key);

  @override
  _AppMainState createState() => _AppMainState();
}

class _AppMainState extends State<AppMain> {
  int currentIndex = 0; // 当前选中的TabBar序号
  late GlobalStore appPageStore;
  final pageController = PageController();

  // @override
  // bool get wantKeepAlive => true;

  // app主页底部bar
  final List<_TabBarData> appBottomBar = [
    _TabBarData(
        title: '首页',
        icon: IconFont(IconNames.icon_home_02),
        selectedIcon: IconFont(IconNames.icon_home_01),
        body: HomePage()),
    _TabBarData(
        title: '商城',
        icon: IconFont(IconNames.icon_shopping_02),
        selectedIcon: IconFont(IconNames.icon_shopping_01),
        body: ShoppingMall()),
    _TabBarData(
        title: '组件',
        icon: IconFont(IconNames.icon_all),
        selectedIcon: IconFont(IconNames.icon_all),
        body: DemoPage()),
    _TabBarData(
        title: '买/卖',
        icon: IconFont(IconNames.icon_business_02),
        selectedIcon: IconFont(IconNames.icon_business_01),
        body: BuySell()),
    _TabBarData(
        title: '我的',
        icon: IconFont(IconNames.icon_my_02),
        selectedIcon: IconFont(IconNames.icon_my_01),
        body: Myself()),
  ];

  @override
  void initState() {
    super.initState();

    handleCurrentIndex();

    // TODO: 需要获取用户登录状态、如果登录了更新用户信息、更新关注单品列表、收藏分类列表等、有没有需要提醒的事项
    Provider.of<UserModel>(context, listen: false).updateUserRelationData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 处理tab默认显示索引
  handleCurrentIndex() {
    if (widget.params != null) {
      // 默认加载页面
      currentIndex = widget.params['pageId'] ?? 0 >= (appBottomBar.length)
          ? (appBottomBar.length - 1)
          : widget.params['pageId'];
    }
  }

  void onTap(int index) {
    pageController.jumpToPage(index);
  }

  /// PageController切换回调，更新TabBar选中状态
  void onPageChanged(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // var build = super.build(context);
    appPageStore = Provider.of<GlobalStore>(context);

    return ColorFiltered(
        colorFilter: ColorFilter.mode(
          appPageStore.getGrayTheme ? Color(0xff757575) : Colors.transparent,
          BlendMode.color,
        ),
        child: GradientBackground(
          child: _scaffoldBody(),
          leftTopColor: Color(0xffecf1ff),
          rightBottomColor: Color(0xfffcf2ff),
        ));
  }

  /// 页面Scaffold层组件
  Widget _scaffoldBody() {
    var model = Provider.of<UserModel>(context);

    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: Colors.transparent,
      ),
      child: Scaffold(
          body: PageView(
            controller: pageController,
            onPageChanged: onPageChanged,
            children: bodyWidget(),
            physics: NeverScrollableScrollPhysics(), // 禁止滑动
          ),

          // 底部栏
          bottomNavigationBar: Container(
            color: Colors.transparent,
            child: ClipRRect(
              clipBehavior: Clip.hardEdge,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0)),
              child: Container(
                color: Colors.transparent,
                child: BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  currentIndex: currentIndex,
                  // 当前页
                  elevation: 5.0,
                  selectedFontSize: 12,
                  // 选中的字体大小 TODO: 自适应
                  unselectedFontSize: 12,
                  // 未选中的字体大小
                  selectedItemColor: AppColors.selectedText,
                  unselectedItemColor: AppColors.unselectedText,
                  onTap: (int idx) async {
                    if (idx > 3) {
                      Provider.of<UserModel>(context, listen: false)
                          .refreshUserInfo();

                      Provider.of<UserModel>(context, listen: false).updateUserRelationData();
                    }
                    if (!model.hasUser && idx > 10) {
                      NavigatorUtils.pushNamed(context, RouteName.login);
                    } else {
                      pageController.jumpToPage(idx);
                    }
                  },
                  items: _generateBottomBars(), // 底部菜单导航
                ),
              ),
            ),
          )),
    );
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
