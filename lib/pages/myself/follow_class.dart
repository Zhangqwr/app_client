import 'package:app_client/api/api.dart';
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
import 'package:pull_to_refresh/pull_to_refresh.dart';

class FollowClassModel extends ViewStateRefreshListModel<FollowClass> {
  @override
  Future<List<FollowClass>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PageFollowClass> resp = await api.followClassList(page:pageNum, size:20);
    if (resp.statusCode ==200 && resp.data!.code == 0){
      return resp.data!.items.asList();
    }
    return [];
  }
}


class FollowClassPage extends StatefulWidget {
  FollowClassPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _FollowClassPageState createState() => _FollowClassPageState();
}

class _FollowClassPageState extends State<FollowClassPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();



  Widget buildFollowNode(BuildContext context, FollowClass item) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text(item.createTime.toString()),
                Text(item.itemName.toString()),
              ],
            ),
          ),
          Divider(
            color: AppColors.settingArrow,
            height: 1,
          ),
        ],
      ),
    );
  }


  Widget buildFollowClass(BuildContext context, FollowClassModel model, Widget? child) {
    if (model.isBusy) {
      return SkeletonList(
        length: model.list.length,
        builder: (context, index) => CoinRankingListItemSkeleton(),
      );
    }
    // return Text("我是列表,长度：" + model.list.length.toString() );
    return SmartRefresher(
        controller: model.refreshController,
        header: WaterDropHeader(),
        footer: RefresherFooter(),
        onRefresh: model.refresh,
        onLoading: model.loadMore,
        enablePullUp: true,
        child: ListView.separated(
            itemCount: model.list.length,
            separatorBuilder: (context, index) => Divider(
              indent: 10,
              endIndent: 10,
              height: 1,
            ),
            itemBuilder: (context, index) {
              FollowClass item = model.list[index];

              return GestureDetector(
                onTap: () {
                  // Navigator.of(context).push(
                  //   new MaterialPageRoute(builder: (context) => new TradeOfferDetail(offerId: item.offerId)),
                  // ).then((data) => {
                  //   if (data == 'refresh'){
                  //     model.refresh(),
                  //   }
                  // });
                },
                child: buildFollowNode(context, item),
              );
            }));
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<FollowClassModel>(context);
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
                    NavigatorUtils.pushNamed(context, RouteName.followMarket);
                  },
                ),
                MaterialButton(
                  child: Text('关注物品'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.followClass);
                  },
                ),
              ]
          )

      ),
      body:Column(
        children: <Widget>[
          TextField(controller: TextEditingController()),
          Flexible(
            child:ProviderWidget<FollowClassModel>(
              builder: buildFollowClass,
              model: model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildFollowClass(context, model, null),
            ),
          ),

        ],
      ),
    );
  }

}
