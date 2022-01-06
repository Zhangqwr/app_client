import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:flutter/material.dart';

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
        title:Stack(
          alignment : AlignmentDirectional.centerEnd,
          children: [
            const Icon( Icons.close),
            TextField(controller: TextEditingController(),
                decoration:InputDecoration(
                  prefixIcon: Icon(
                    Icons.search,
                    // size: 24,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                )
            ),
          ],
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
            icon: const Icon(Icons.add_alert_outlined),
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
