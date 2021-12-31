import 'package:app_client/provider/provider_widget.dart';
import 'package:app_client/provider/view_state_refresh_list_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';


class FollowMarketModel extends ViewStateRefreshListModel<FollowMarket> {
  @override
  Future<List<FollowMarket>> loadData({int pageNum = 0}) async {
    final api = Openapi().getMeApi();
    Response<PageFollowMarket> resp = await api.followMarketList(page:pageNum, size:20);
    if (resp.statusCode ==200 && resp.data!.code == 0){
      return resp.data!.items.asList();
    }
    return [];
  }
}


class FollowMarketPage extends StatefulWidget {
  FollowMarketPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _FollowMarketPageState createState() => _FollowMarketPageState();
}

class _FollowMarketPageState extends State<FollowMarketPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  Widget buildFollowMarket(BuildContext context, FollowMarketModel model, Widget? child) {
    return Text("我是列表,长度：" + model.list.length.toString() );
  }

  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    var model = Provider.of<FollowMarketModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.appBackground,
          title: Row(
              children: <Widget>[
                MaterialButton(
                  child: Text('关注商品'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
                MaterialButton(
                  child: Text('关注物品'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
              ]
          )

      ),
      body: ProviderWidget<FollowMarketModel>(
        builder: buildFollowMarket,
        model: FollowMarketModel(),
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildFollowMarket(context, model, null),

      ),
    );
  }


}
