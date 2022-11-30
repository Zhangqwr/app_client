import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers_demo.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/async/demo.dart';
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
        title: const Text('组件列表'),
      ),
      body: CustomScrollView(
        slivers: [
          // _buildItem('带TabBar的导航栏', () {
          //   Log.d('点击');
          // })
          _buildItem('国际化使用', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoIntlPage);
          }),
          _buildItem('Widget：输入框（只能跳转到搜索页面）', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoSearchEnter);
          }),
          _buildItem('Widget：输入框（可以获取输入的内容）', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoSearchKeyword);
          }),
          _buildItem('全屏Dialog', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoAppDialog);
          }),
          _buildItem('自定义TabBar', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoCustomTabBar);
          }),
          _buildItem('带TabBar的AppBar', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoTabAppBarPage);
          }),
          _buildItem('加载网络图片', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoNetImagePage);
          }),
          _buildItem('测试页面旋转', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoScreenRotate);
          }),
          _buildItem('自定义处理Gif图片播放过程', () {
            NavigatorUtils.pushNamed(context, DemoRoutesName.demoShowGifPage);
          }),
          _buildItem('SliverAppBar样式', () {
            NavigatorUtils.pushNamed(
                context, DemoRoutesName.demoSliverAppBarPage);
          }),
          _buildItem('无数据、加载、错误占位视图', () {
            NavigatorUtils.pushNamed(
                context, DemoRoutesName.demoPlaceholderPage);
          }),
          SliverToBoxAdapter(
            child: Counter(
              times: 10,
              onFinished: () {
                Log.d('demo 计时器已结束');
              },
            ),
          ),
          _buildItem('异步组件', () {
            NavigatorUtils.pushNamed(context, AsyncWidgetDemoPage.routeName);
          }),
        ],
      ),
    );
  }

  SliverToBoxAdapter _buildItem(String title, GestureTapCallback? onTap) {
    return SliverToBoxAdapter(
      child: InkWell(
        onTap: onTap,
        child: Container(padding: const EdgeInsets.all(16), child: Text(title)),
      ),
    );
  }
}
