import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_client/constants/colors.dart';
import 'package:app_client/gen/assets.gen.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/pages/Login/Login.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:provider/provider.dart';

import '../../provider/global.p.dart';
import '../../routes/routeName.dart';
import '../../utils/index.dart' show PermUtil;
import 'account/account.dart';

class AppMain extends StatefulWidget {
  final params;
  AppMain({
    Key? key,
    this.params,
  }) : super(key: key);

  @override
  _AppMainState createState() => _AppMainState();
}

class _AppMainState extends State<AppMain> with AutomaticKeepAliveClientMixin {
  int currentIndex = 0; // 接收bar当前点击索引
  bool physicsFlag = true; // 是否禁止左右滑动跳转tab
  late GlobalStore appPageStore;
  late PageController pageController;
  final double widthWrap = 550.w;
  bool downloadFlag = false; // 是否正在下载
  double downAppProgress = 0;
  bool needRefreshOtp = true;
  // OtaEvent currentEvent = ;

  @override
  bool get wantKeepAlive => true;

  // app主页底部bar
  final List<Map<String, dynamic>> appBottomBar = [
    {
      'title': '商城',
      'icon': Assets.images.tab.home.path,
      'activeIcon': Assets.images.tab.homeFill.path,
      'body': Login(),
    },
    {
      'title': '资讯',
      'icon': Assets.images.tab.home.path,
      'activeIcon': Assets.images.tab.homeFill.path,
      'body': AccountPage(),
    },
    {
      'title': '库存',
      'icon': Assets.images.tab.confirm.path,
      'activeIcon': Assets.images.tab.confirmFill.path,
      'body': AccountPage(),
    },
    {
      'title': '出售',
      'icon': Assets.images.tab.confirm.path,
      'activeIcon': Assets.images.tab.confirmFill.path,
      'body': AccountPage(),
    },
    {
      'title': '我',
      'icon': Assets.images.tab.my.path,
      'activeIcon': Assets.images.tab.myFill.path,
      'body': AccountPage(),
    },
  ];

  @override
  void initState() {
    super.initState();

    // if (Platform.isAndroid) {
    //   getNewAppVer(); // 更新APP版本检查
    // }

    handleCurrentIndex();
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      appPageStore.saveController(pageController);
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }


  _showOtpRemovedDialog(){
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_){
          List<Widget> contentList=[];
          var style=TextStyle(fontSize: 15,);
          contentList.add(Text("您的部分令牌已失效，已将其删除",style: style,));
          contentList.insert(0, Container(height: 0.4,color: Colors.black,margin: EdgeInsets.only(top: 5,bottom: 5),));
          return CupertinoAlertDialog(
            title:Text('提示',style:TextStyle(fontSize: 18,fontWeight: FontWeight.w600)),
            content: Container(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: contentList
              ),
            ),
            actions: <Widget>[
              FlatButton(
                child: Text('好的'),
                textColor: Colors.blue,
                onPressed: (){
                  Navigator.pop(context);
                },
              ),

            ],
          );
        }
    );
  }


  /// 处理tab默认显示索引
  handleCurrentIndex() {
    if (widget.params != null) {
      // 默认加载页面
      currentIndex = widget.params['pageId'] ?? 0 >= (appBottomBar.length)
          ? (appBottomBar.length - 1)
          : widget.params['pageId'];
    }

    // 初始化tab控制器
    pageController = PageController(initialPage: currentIndex, keepPage: true);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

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
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: <Widget>[
          PageView(
            controller: pageController,
            physics: physicsFlag ? NeverScrollableScrollPhysics() : null,
            children: bodyWidget(), // tab页面主体
            // 监听滑动
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          // Positioned(
          // bottom: 30,
          // child: DoubleBackExitApp(),
          // ),
        ],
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
          if (!model.hasUser && idx > 0) {
            NavigatorUtils.pushNamed(context, RouteName.login);
          } else {
            setState(() {
              currentIndex = idx;
            });
            pageController.jumpToPage(idx); // 跳转
          }
        },
        items: _generateBottomBars(), // 底部菜单导航
      ),
    );
  }

  /// tab视图内容区域
  List<Widget> bodyWidget() {
    try {
      return appBottomBar
          .map((itemData) => itemData['body'] as Widget)
          .toList();
    } catch (e) {
      throw Exception('appBottomBar变量缺少body参数，errorMsg:$e');
    }
  }

  /// 生成底部菜单导航
  List<BottomNavigationBarItem> _generateBottomBars() {
    try {
      return appBottomBar.map<BottomNavigationBarItem>((itemData) {
        return BottomNavigationBarItem(
          icon: Image.asset(itemData['icon'], width: 44.sp, height: 44.sp),
          activeIcon:
              Image.asset(itemData['activeIcon'], width: 44.sp, height: 44.sp),
          label: itemData['title'],
          backgroundColor: AppColors.barBackground,
        );
      }).toList();
    } catch (e) {
      throw Exception('appBottomBar数据缺少参数、或字段类型不匹配, errorMsg:$e');
    }
  }
}
