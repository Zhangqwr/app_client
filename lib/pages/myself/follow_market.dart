import 'package:app_client/api/api.dart';
import 'package:app_client/gen/assets.gen.dart';
import 'package:app_client/provider/provider_widget.dart';
import 'package:app_client/provider/view_state_refresh_list_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/widgets/skeleton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';


class FollowMarketModel extends ViewStateRefreshListModel<FollowMarket> {
  @override
  Future<List<FollowMarket>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PageFollowMarket> resp = await api.followMarketList(page:pageNum, size:20);
    Logger logger = Logger();
    logger.i(resp);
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

  // @override
  // void initState() {
  //   super.initState();
  // }
  //
  // @override
  // void dispose() {
  //   // super.dispose();
  // }

  Widget buildFollowMarket(BuildContext context, FollowMarketModel model, Widget? child) {
    if (model.isBusy) {
      return SkeletonList(
        length: model.list.length,
        builder: (context, index) => CoinRankingListItemSkeleton(),
      );
    }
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
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildFollowMarket(context, model, null),

      ),
    );
  }


}


class CoinRankingListItemSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BottomBorderDecoration(),
      child: ListTile(
          dense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          title: Row(children: <Widget>[
            SkeletonBox(width: 20, height: 10),
            SizedBox(width: 20),
            SkeletonBox(width: 250, height: 10)
          ]),
          trailing: SkeletonBox(width: 20, height: 10)),
    );
  }
}