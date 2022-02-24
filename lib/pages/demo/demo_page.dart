import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:flutter/material.dart';

class DemoPage extends StatefulWidget {
  const DemoPage({Key? key}) : super(key: key);

  @override
  _DemoPageState createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('组件列表'),
      ),
      body: CustomScrollView(
        slivers: [
          // _buildItem('带TabBar的导航栏', () {
          //   print('点击');
          // })
          _buildItem('国际化使用', () {
            NavigatorUtils.pushNamed(context, RouteName.demoIntlPage);
          }),
          _buildItem('Widget：输入框（只能跳转到搜索页面）', () {
            NavigatorUtils.pushNamed(context, RouteName.demoSearchEnter);
          }),
          _buildItem('Widget：输入框（可以获取输入的内容）', () {
            NavigatorUtils.pushNamed(context, RouteName.demoSearchKeyword);
          }),
          _buildItem('饰品卡片相关', () {
            NavigatorUtils.pushNamed(context, RouteName.demoAccessoryWidgets);
          }),
          _buildItem('全屏Dialog', () {
            NavigatorUtils.pushNamed(context, RouteName.demoAppDialog);
          }),
          _buildItem('自定义TabBar', () {
            NavigatorUtils.pushNamed(context, RouteName.demoCustomTabBar);
          }),
          _buildItem('带TabBar的AppBar', () {
            NavigatorUtils.pushNamed(context, RouteName.demoTabAppBarPage);
          }),
          _buildItem('加载网络图片', () {
            NavigatorUtils.pushNamed(context, RouteName.demoNetImagePage);
          }),
          _buildItem('测试页面旋转', () {
            NavigatorUtils.pushNamed(context, RouteName.demoScreenRotate);
          }),
          _buildItem('自定义处理Gif图片播放过程', () {
            NavigatorUtils.pushNamed(context, RouteName.demoShowGifPage);
          }),
          _buildItem('SliverAppBar样式', () {
            NavigatorUtils.pushNamed(context, RouteName.demoSliverAppBarPage);
          }),
          _buildItem('无数据、加载、错误占位视图', () {
            NavigatorUtils.pushNamed(context, RouteName.demoPlaceholderPage);
          }),
          SliverToBoxAdapter(
            child: Counter(
              times: 10,
              onFinished: () {
                print('demo 计时器已结束');
              },
            ),
          )
        ],
      ),
    );
  }

  SliverToBoxAdapter _buildItem(String title, GestureTapCallback? onTap) {
    return SliverToBoxAdapter(
      child: InkWell(
        onTap: onTap,
        child: Container(padding: EdgeInsets.all(16), child: Text('${title}')),
      ),
    );
  }
}
