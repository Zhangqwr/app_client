import 'package:flutter/material.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/constants/pair.dart';
import 'package:guard/models/otp_auth.dart';
import 'package:guard/models/trade_offers_entity.dart';
import 'package:guard/models/view_model/otp_model.dart';
import 'package:guard/models/view_model/trade_offer_model.dart';
import 'package:guard/pages/AppMain/trade_offer/trade_offer_detail.dart';
import 'package:guard/provider/provider_widget.dart';
import 'package:guard/widgets/skeleton.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:guard/gen/assets.gen.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:provider/provider.dart';
import 'package:guard/constants/gaps.dart';
import 'package:sp_util/sp_util.dart';

class TradeOffer extends StatefulWidget {
  TradeOffer({Key? key, this.params}) : super(key: key);
  final params;
  bool canShowData = false;

  @override
  _TradeOfferState createState() => _TradeOfferState();
}

class _TradeOfferState extends State<TradeOffer> {

  late List<TradeOffer> _list;
  String noDataText = "加载中...";

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  RefreshConfiguration refreshConfiguration() {
    var model1 = Provider.of<TradeOfferModel>(context);
    var model2 = Provider.of<UserModel>(context);



    List<OtpAuth>? tokenList = Provider.of<OtpModel>(context).list;
    String spOptKey = 'loc_opt_list';

    tokenList = SpUtil.getObjList(
        spOptKey, (v) => OtpAuth.fromJson(v as Map<String, dynamic>))!;
    if(tokenList.length>0){
      for(int i=0;i<tokenList.length;i++){
        if(tokenList[i].label==model2.user!.email){
          widget.canShowData = true;
          break;
        }else{
          widget.canShowData = false;
        }
      }
    }else{
      widget.canShowData = false;
    }

    return RefreshConfiguration(
      footerTriggerDistance: 15,
      dragSpeedRatio: 0.91,
      headerBuilder: () => MaterialClassicHeader(
        backgroundColor: AppColors.appBackground,
      ),
      footerBuilder: () => ClassicFooter(),
      enableLoadingWhenNoData: false,
      enableRefreshVibrate: false,
      enableLoadMoreVibrate: false,
      shouldFooterFollowWhenNotFull: (state) {
        return false;
      },
      child: !widget.canShowData?_emptyView2:Scaffold(
        backgroundColor: AppColors.appBackground,
        body: ProviderWidget2<TradeOfferModel, UserModel>(
          model1: TradeOfferModel(),
          model2: UserModel(),
          onModelReady: (model1, model2) => model1.initData(),
          autoDispose: true,
          child: buildTradeOffer(context, model1, model2, null),
          builder: buildTradeOffer,
        ),
      ),

    );
  }

  @override
  Widget build(BuildContext context) {

    var model2 = Provider.of<UserModel>(context);
    return Scaffold(
        appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            leading: Container(
              margin: EdgeInsets.only(left: 10),
              child: FadeInImage.assetNetwork(
                placeholder: Assets.images.homeIconDefaultBusinessAvatar.path,
                fit: BoxFit.contain,
                image: model2.user!.avatarUrl ??
                    Assets.images.homeIconDefaultBusinessAvatar.path,
                width: 40.0,
                height: 40.0,
              ),
            ),
            leadingWidth: 40,
            title: Text(
              '确认',
              style: Style.white18,
            ),
            backgroundColor: AppColors.appBackground),
        body: refreshConfiguration());
  }

  Widget buildHeader(BuildContext context, TradeOffersData? item) {
    String headUrl = "";
    if (item == null) {
      return buildLeft(context, headUrl);
    } else {
      if (item.direction == 2) {
        headUrl = item.senderAvatar!;
      } else if (item.direction == 1) {
        headUrl = item.receiverAvatar!;
      }
    }

    if (headUrl.length == 0) {
      return buildLeft(context, headUrl);
    }
    return Image.network(
      headUrl,
      height: 50,
      width: 50,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;

        return Container(
          width: 50,
          height: 50,
          alignment: Alignment.center,
          child: CircularProgressIndicator(
            value: 0.1,
          ),
        );
      },
    );
  }

  ///无令牌的视图
  Widget get _emptyView2 {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colours.app_main,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.asset(Assets.images.noData.path,
            height: 200,
            width: 200,
          ),
          Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text("您没有绑定该账号令牌",style: TextStyle(color: AppColors.secondaryElement),),
          )
        ],
      ),
    );
  }

  ///数据为空的视图
  Widget get _emptyView {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colours.app_main,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.asset(Assets.images.noData.path,
            height: 200,
            width: 200,
          ),
          Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(noDataText,style: TextStyle(color: AppColors.secondaryElement),),
          )
        ],
      ),
    );
  }

  Widget buildLeft(BuildContext context, String? headUrl) {
    return Container(
      width: 50,
      height: 50,
      color: Colors.red,
    );
  }

  Widget buildRight(BuildContext context, TradeOffersData item) {

    return Container(
      padding: EdgeInsets.only(left: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            child: Text(
              item.desc(),
              textAlign: TextAlign.left,
              style: Style.white16,
            ),
          ),
          Gaps.vGap5,
          Container(
             width: 260,
              child:RichText(
                text: TextSpan(
                  text: item.direction == 1 ? "给出" : "获得",
                  style: TextStyle(color: AppColors.subtitleText, fontSize: 13),
                  children: [
                    // color_theme_EDFF
                    TextSpan(
                      text: item.senderCount.toString(),
                      style: TextStyle(
                          color: item.direction == 1
                              ? Colours.color_theme_EDFF
                              : AppColors.goldText,
                          fontSize: 13),
                    ),
                    TextSpan(
                      text: item.itemDesc(),
                      style: TextStyle(color: AppColors.subtitleText, fontSize: 13),
                    )
                  ],
                ),
              )
          ),
          Container(
              width: 260,
              child:RichText(
                text: TextSpan(
                  text: item.direction == 1 ? "给出" : "获得",
                  style: TextStyle(color: AppColors.subtitleText, fontSize: 13),
                  children: [
                    // color_theme_EDFF
                    TextSpan(
                      text: item.receiverCount.toString(),
                      style: TextStyle(
                          color: item.direction == 1
                              ? AppColors.goldText
                              : Colours.color_theme_EDFF,
                          fontSize: 13),
                    ),
                    TextSpan(
                      text: item.itemDesc2(),
                      style: TextStyle(color: AppColors.subtitleText, fontSize: 13),
                    )
                  ],
                ),
              )
          )

        ],
      ),
    );
  }

  Widget buildOffer(BuildContext context, TradeOffersData item) {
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
                buildHeader(context, item),
                buildRight(context, item),
              ],
            ),
          ),
          Divider(
            color: AppColors.settingArrow,
            height: 3,
          ),
          Gaps.vGap10,
          Container(
            width: double.infinity,
            child: Text(
              item.createTime,
              textAlign: TextAlign.right,
              style: TextStyle(color: AppColors.settingTitle, fontSize: 15),
            ),
          ),
          Gaps.vGap10,
        ],
      ),
    );
  }

  Widget buildTradeOffer(BuildContext context, TradeOfferModel model,
      UserModel user, Widget? child) {
    if (model.isBusy) {
      noDataText = "加载中...";
      return 1==1?_emptyView:SkeletonList(
        length: model.list.length,
        builder: (context, index) => CoinRankingListItemSkeleton(),
      );
    }else{
      noDataText = "暂无报价";
    }
    return SmartRefresher(
        controller: model.refreshController,
        header: WaterDropHeader(),
        footer: RefresherFooter(),
        onRefresh: model.refresh,
        onLoading: model.loadMore,
        enablePullUp: true,
        child: model.list.length<=0?_emptyView:ListView.separated(
            itemCount: model.list.length,
            separatorBuilder: (context, index) => Divider(
                  indent: 10,
                  endIndent: 10,
                  height: 1,
                ),
            itemBuilder: (context, index) {
              TradeOffersData item = model.list[index];
              // 根据item与当前user的信息比较来判断方向
              if (item.receiverOpenId == user.user!.openId) {
                item.direction = 2;
              } else if (item.senderOpenId == user.user!.openId) {
                item.direction = 1;
              }

              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    new MaterialPageRoute(builder: (context) => new TradeOfferDetail(offerId: item.offerId)),
                  ).then((data) => {
                    if (data == 'refresh'){
                      model.refresh(),
                    }
                  });
                },
                child: buildOffer(context, item),
              );
            }));
  }
}

/// 通用的footer
///
/// 由于国际化需要context的原因,所以无法在[RefreshConfiguration]配置
class RefresherFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClassicFooter(
//      failedText: S.of(context).loadMoreFailed,
//      idleText: S.of(context).loadMoreIdle,
//      loadingText: S.of(context).loadMoreLoading,
//      noDataText: S.of(context).loadMoreNoData,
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
