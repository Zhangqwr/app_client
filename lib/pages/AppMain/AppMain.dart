import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/models/api_result_entity.dart';
import 'package:guard/models/otp_auth.dart';
import 'package:guard/models/recover_status_entity.dart';
import 'package:guard/models/view_model/otp_model.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/pages/Login/Login.dart';
import 'package:guard/routes/navigator_util.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:guard/gen/assets.gen.dart';
import 'package:sp_util/sp_util.dart';
import '../../provider/global.p.dart';
import '../../routes/routeName.dart';
import 'account/account.dart';
import 'trade_offer/trade_offer.dart';
import 'dart:io';
import 'package:package_info/package_info.dart';
import 'package:guard/repositorys/repository.dart';
import 'package:guard/models/app_version_entity.dart';
import 'package:ota_update/ota_update.dart';
import 'package:guard/widgets/toast.dart';
import '../../utils/index.dart' show PermUtil;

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
      'body': TradeOffer(),
    },
    {
      'title': '库存',
      'icon': Assets.images.tab.confirm.path,
      'activeIcon': Assets.images.tab.confirmFill.path,
      'body': TradeOffer(),
    },
    {
      'title': '出售',
      'icon': Assets.images.tab.confirm.path,
      'activeIcon': Assets.images.tab.confirmFill.path,
      'body': TradeOffer(),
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


  /// 获取最新版本
  getNewAppVer() async {

    AppVersionEntity appVersion = await Repository.getLatestAppVersion();
    if(appVersion!=null&&appVersion.data!=null){
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String buildNumber = packageInfo.buildNumber;

      if(int.parse(buildNumber) < appVersion.data!.buildVersion!){
        //版本不符弹出对话框
        _showUpdateDialog(appVersion.data!);
      }
    }
  }

  /// 检查本地令牌有效性
  checkRecoversStatus() async {
    var md = Provider.of<OtpModel>(context);
    String spOptKey = 'loc_opt_list';

    List<OtpAuth> _list = SpUtil.getObjList(
        spOptKey, (v) => OtpAuth.fromJson(v as Map<String, dynamic>))!;
    List<String> recovers = [];
    if(_list.length>0){
      for(int i=0;i<_list.length;i++){
        recovers.add(_list[i].secret);
      }

      RecoverStatusEntity result = await Repository.batchCheckRecoverStatus(recovers);
      if(result!=null&&result.data!=null){
        bool needRemove = false;
        for(final item in result.data!){
          if(item.status==0){
            needRemove = true;
            for(final otp in _list){
              if(otp.secret==item.recover){
                md.removeWhere(otp);
                break;
              }
            }
          }
        }

        if(needRemove){
          // 弹出提示告知用户
          _showOtpRemovedDialog();
        }
        needRefreshOtp = false;
      }
    }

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
  _showUpdateDialog(AppVersionData data){
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_){
          List<Widget> contentList=[];
          var style=TextStyle(fontSize: 15,);
          contentList.add(Text(data.showVersion!,style: style,));
          contentList.add(Text("更新内容：",style: style,));
          contentList.add(Text(data.description!,style: style,));
          contentList.insert(0, Container(height: 0.4,color: Colors.black,margin: EdgeInsets.only(top: 5,bottom: 5),));
          return CupertinoAlertDialog(
            title:Text('版本更新',style:TextStyle(fontSize: 18,fontWeight: FontWeight.w600)),
            content: Container(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: contentList
              ),
            ),
            actions: <Widget>[
              FlatButton(
                child: Text('取消'),
                textColor: Colors.grey,
                onPressed: (){
                  Navigator.pop(context);
                },
              ),
              FlatButton(
                child: Text('更新'),
                textColor: Colors.blue,
                onPressed: ()async{
                  // if(Platform.isAndroid){
                  //   //安卓应用内下载
                  //   Navigator.pop(context);
                  //   tryOtaUpdate(data);
                  // }else{
                  //   //ios 跳转商店
                  //   // if(await canLaunch(serviceVersion.iosAddress)){
                  //   //   await launch(serviceVersion.iosAddress);
                  //   // }else{
                  //   //   throw 'Could not launch ';
                  //   // }
                  // }
                },
              )
            ],
          );
        }
    );
  }


  Future<void> tryOtaUpdate(AppVersionData data) async {
    // 获取APP安装路径
    Directory appDocDir = await getApplicationDocumentsDirectory();
    String appDocPath = appDocDir.path;
    try {
      OtaUpdate()
          .execute(data.url!, destinationFilename: 'update_app.apk')
          .listen(
            (OtaEvent event) {
              print(event);
              // setState(() => currentEvent = event);
              switch (event.status) {
                case OtaStatus.DOWNLOADING: // 下载中
                  // toastInfo("下载中..."+double.parse(event.value!).toString()+"%");
                  setState(() {
                    downAppProgress = double.parse(event.value!);
                  });
                  break;
                case OtaStatus.INSTALLING: //安装中
                  toastInfo("安装中...");
                  setState(() {
                    downAppProgress = 100;
                  });
                  OpenFile.open("${appDocPath}/update_app.apk");
                  Navigator.pop(context);
                  break;
                case OtaStatus.PERMISSION_NOT_GRANTED_ERROR: // 权限错误
                  toastInfo('更新失败，请稍后再试');
                  PermUtil.storagePerm(); // 权限申请
                  break;
                default:
                  toastInfo(event.status.toString());
              }
        },
      );
    } catch (e) {
      print('Failed to make OTA update. Details: $e');
    }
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
    if(needRefreshOtp){
      checkRecoversStatus();
    }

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
