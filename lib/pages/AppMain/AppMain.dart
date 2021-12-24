import 'package:app_client/pages/home/home.dart';
import 'package:app_client/pages/hypermarket/hypermarket.dart';
import 'package:app_client/pages/personal/personal.dart';
import 'package:app_client/pages/transaction/transaction.dart';

import 'dart:io';

import 'package:app_client/pages/buy/buy_sell.dart';
import 'package:app_client/pages/market/Market.dart';
import 'package:app_client/pages/myself/myself.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_client/constants/colors.dart';
import 'package:app_client/gen/assets.gen.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:provider/provider.dart';

import '../../provider/global.p.dart';
import '../../routes/routeName.dart';
import '../../utils/index.dart' show PermUtil;

class _TabBarData {
  final String title;
  final String image;
  final String selectedImage;
  final Widget body;
  _TabBarData(
      {required this.title,
      required this.image,
      required this.selectedImage,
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
        image: Assets.images.tab.home.path,
        selectedImage: Assets.images.tab.homeFill.path,
        body: HomePage()),
    _TabBarData(
        title: '商城',
        image: Assets.images.tab.home.path,
        selectedImage: Assets.images.tab.homeFill.path,
        body: HypermarketPage()),
    _TabBarData(
        title: '买/卖',
        image: Assets.images.tab.confirm.path,
        selectedImage: Assets.images.tab.confirmFill.path,
        body: TransactionPage()),
    _TabBarData(
        title: '我的',
        image: Assets.images.tab.my.path,
        selectedImage: Assets.images.tab.myFill.path,
        body: Myself()),
  ];

  @override
  void initState() {
    super.initState();

    handleCurrentIndex();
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

  void xxx(int a, int b, int c) {}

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
    // appPageStore.setTheme(themeDarkBlue);

    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        appPageStore.getGrayTheme ? Color(0xff757575) : Colors.transparent,
        BlendMode.color,
      ),
      child: _scaffoldBody(),
    );
  }

  /// 页面Scaffold层组件
  Widget _scaffoldBody() {
    var model = Provider.of<UserModel>(context);

    return Scaffold(
      // 全局设置背景色,貌似没什么太大作用
      backgroundColor: AppColors.appBackground,

      body: PageView(
        controller: pageController,
        onPageChanged: onPageChanged,
        children: bodyWidget(),
        physics: NeverScrollableScrollPhysics(), // 禁止滑动
      ),

      // 底部栏
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.barBackground,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        // 当前页
        elevation: 5.0,
        selectedFontSize: 26.sp,
        // 选中的字体大小
        unselectedFontSize: 26.sp,
        // 未选中的字体大小
        selectedItemColor: AppColors.selectedText,
        unselectedItemColor: AppColors.unselectedText,
        onTap: (int idx) async {
          if (!model.hasUser && idx > 10) {
            NavigatorUtils.pushNamed(context, RouteName.login);
          } else {
            pageController.jumpToPage(idx);
          }
        },
        items: _generateBottomBars(), // 底部菜单导航
      ),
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
          icon: Image.asset(itemData.image, width: 44.sp, height: 44.sp),
          activeIcon:
              Image.asset(itemData.selectedImage, width: 44.sp, height: 44.sp),
          label: itemData.title,
          backgroundColor: AppColors.barBackground,
        );
      }).toList();
    } catch (e) {
      throw Exception('appBottomBar数据缺少参数、或字段类型不匹配, errorMsg:$e');
    }
  }
}
