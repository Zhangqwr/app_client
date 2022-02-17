import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/skeleton.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WantLaunchModel extends ViewStateRefreshListModel<Wanted> {
  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    // final api = getOpenapi().getWantedApi();
    // final String status =
    // "success"; // String | 不传为全部；wanting：正在求购；success: 求购成功；cancel: 求购终止；
    // Response<PageWanted> resp =
    //     await api.wantedLog(status: status, page: pageNum, size: pageSize);
    // if (resp.statusCode == 200 && resp.data!.code == 0) {
    //   return resp.data!.items.asList();
    // }
    return [];
  }
}

class WantLaunchPage extends StatefulWidget {
  WantLaunchPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantLaunchPageState createState() => _WantLaunchPageState();
}

class _WantLaunchPageState extends State<WantLaunchPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<WantLaunchModel>(context);
    return MyWrap.wantScaffold(
      context,
      2,
      SafeArea(
        child: ProviderWidget<WantLaunchModel>(
          builder: buildWantedLog,
          model: model,
          onModelReady: (model) => model.initData(),
          autoDispose: true,
          child: buildWantedLog(context, model, null),
        ),
      ),
    );
  }
}

Widget buildWantedLog(
    BuildContext context, WantLaunchModel model, Widget? child) {
  if (model.isBusy) {
    return SkeletonList(
      length: model.list.length,
      builder: (context, index) => CoinRankingListItemSkeleton(),
    );
  }
  // return Text("我是列表,长度：" + model.list.length.toString() );
  return SmartRefresher(
      controller: model.refreshController,
      header: CustomRefreshHeader(),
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
            Wanted item = model.list[index];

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
              child: buildNode(context, item),
            );
          }));
}

Widget buildNode(BuildContext context, Wanted item) {
  return Container(
    margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
    padding: EdgeInsets.only(top: 16, left: 16, right: 16),
    decoration: BoxDecoration(
      color: Colours.transaction_bg,
      //设置四周圆角 角度
      borderRadius: BorderRadius.all(Radius.circular(6.0)),
      //设置四周边框
      border: Border.all(width: 1, color: AppColors.appBackground),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(item.createTime.toString()),
              Text(item.wantedId),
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
