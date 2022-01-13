import 'package:cs2go_app/constants/GradientBackground.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('初始化首页');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          // leading: const Icon( Icons.search),
          title: TextField(controller: TextEditingController(),
              decoration:InputDecoration(
                prefixIcon: Icon(Icons.search,),
                suffix: IconButton(icon: new Icon(Icons.close), onPressed: () {}),
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              )
          ),
          // title:TextField(controller: TextEditingController()),
          actions: [
            IconButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.mySettings);
              },
              icon: const Icon(Icons.settings),
            ),
            IconButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.myMessages);
              },
              icon: Badge(badgeContent: Text('3'), child: Icon(Icons.settings),),
            ),
          ],
        ),
        body: Container(),
    );

  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
